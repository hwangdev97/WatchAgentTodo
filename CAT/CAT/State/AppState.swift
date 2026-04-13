import Foundation
import SwiftUI

@Observable
final class AppState {
    var monitoredFiles: [MonitoredFile] = []
    var selectedFileID: TodoFileID?
    var isWatching: Bool = false
    var error: String?

    var watchedDirectory: URL? {
        didSet {
            if let url = watchedDirectory {
                UserDefaults.standard.set(
                    url.path, forKey: "watchedDirectoryPath")
            } else {
                UserDefaults.standard.removeObject(
                    forKey: "watchedDirectoryPath")
            }
        }
    }

    @ObservationIgnored
    private var watchTask: Task<Void, Never>?

    @ObservationIgnored
    private let parser = MarkdownParser()

    @ObservationIgnored
    private(set) var floatingPanel = FloatingPanelController()

    // MARK: - Computed

    var selectedFile: MonitoredFile? {
        guard let id = selectedFileID else { return nil }
        return monitoredFiles.first { $0.id == id }
    }

    var totalTodoCount: Int {
        monitoredFiles.reduce(0) { $0 + $1.todoCount }
    }

    var completedTodoCount: Int {
        monitoredFiles.reduce(0) { $0 + $1.completedCount }
    }

    // MARK: - Init

    init() {
        if let path = UserDefaults.standard.string(
            forKey: "watchedDirectoryPath")
        {
            watchedDirectory = URL(fileURLWithPath: path)
        }
    }

    // MARK: - Actions

    func setWatchedDirectory(_ url: URL) {
        stopWatching()
        watchedDirectory = url
        monitoredFiles = []
        selectedFileID = nil
        startWatching()
    }

    func startWatching() {
        guard let directory = watchedDirectory else { return }
        guard watchTask == nil else { return }

        isWatching = true
        error = nil

        let parser = self.parser

        watchTask = Task.detached { [weak self] in
            let watcher = FileWatcher(directory: directory)

            for await event in watcher.events() {
                guard !Task.isCancelled else { break }

                switch event {
                case .initialScan(let urls):
                    var files: [MonitoredFile] = []
                    for url in urls {
                        let file = Self.buildMonitoredFile(
                            url: url, parser: parser)
                        files.append(file)
                    }
                    let sortedFiles = files.sorted {
                        $0.displayName < $1.displayName
                    }
                    await MainActor.run { [weak self] in
                        self?.monitoredFiles = sortedFiles
                    }

                case .changed(let url):
                    let file = Self.buildMonitoredFile(
                        url: url, parser: parser)
                    await MainActor.run { [weak self] in
                        guard let self else { return }
                        let fileID = TodoFileID(url: url)
                        if let index = self.monitoredFiles.firstIndex(
                            where: { $0.id == fileID })
                        {
                            self.monitoredFiles[index] = file
                        } else {
                            self.monitoredFiles.append(file)
                            self.monitoredFiles.sort {
                                $0.displayName < $1.displayName
                            }
                        }
                    }

                case .removed(let url):
                    let fileID = TodoFileID(url: url)
                    await MainActor.run { [weak self] in
                        self?.monitoredFiles.removeAll { $0.id == fileID }
                        if self?.selectedFileID == fileID {
                            self?.selectedFileID = nil
                        }
                    }
                }
            }
        }
    }

    @MainActor
    func toggleFloatingTodos() {
        floatingPanel.toggle(appState: self)
    }

    func stopWatching() {
        watchTask?.cancel()
        watchTask = nil
        isWatching = false
    }

    func refreshAll() async {
        guard let directory = watchedDirectory else { return }
        let scanner = DirectoryScanner()
        let urls = scanner.scanForTodoFiles(in: directory)
        let parser = self.parser

        let files =
            urls
            .map { Self.buildMonitoredFile(url: $0, parser: parser) }
            .sorted { $0.displayName < $1.displayName }

        monitoredFiles = files
    }

    func refreshFile(_ url: URL) async {
        let parser = self.parser
        let file = Self.buildMonitoredFile(url: url, parser: parser)
        let fileID = TodoFileID(url: url)

        if let index = monitoredFiles.firstIndex(where: { $0.id == fileID }) {
            monitoredFiles[index] = file
        }
    }

    // MARK: - Helpers

    nonisolated private static func buildMonitoredFile(
        url: URL, parser: MarkdownParser
    ) -> MonitoredFile {
        var items: [TodoItem] = []
        var errorMessage: String?
        var modDate = Date()

        do {
            items = try parser.parse(contentsOf: url)
            let attrs = try FileManager.default.attributesOfItem(
                atPath: url.path)
            modDate =
                attrs[.modificationDate] as? Date ?? Date()
        } catch {
            errorMessage = error.localizedDescription
        }

        return MonitoredFile(
            id: TodoFileID(url: url),
            displayName: url.projectDisplayName,
            items: items,
            lastModified: modDate,
            errorMessage: errorMessage
        )
    }
}
