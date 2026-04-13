import AsyncAlgorithms
import Foundation

enum FileWatcherEvent: Sendable {
    case initialScan([URL])
    case changed(URL)
    case removed(URL)
}

nonisolated final class FileWatcher: Sendable {
    private let directory: URL

    init(directory: URL) {
        self.directory = directory
    }

    func events() -> AsyncStream<FileWatcherEvent> {
        let directory = self.directory

        return AsyncStream { continuation in
            let task = Task.detached {
                // Initial scan
                let scanner = DirectoryScanner()
                let existingFiles = scanner.scanForTodoFiles(in: directory)
                continuation.yield(.initialScan(existingFiles))

                // Watch for changes
                let rawEvents = fileEventStream(
                    paths: [directory.path],
                    latency: 0.3
                )

                for await changedPaths in rawEvents.debounce(for: .milliseconds(250)) {
                    let fm = FileManager.default
                    for path in changedPaths {
                        let url = URL(fileURLWithPath: path)
                        guard url.isTodoFile else { continue }

                        if fm.fileExists(atPath: path) {
                            continuation.yield(.changed(url))
                        } else {
                            continuation.yield(.removed(url))
                        }
                    }
                }

                continuation.finish()
            }

            continuation.onTermination = { @Sendable _ in
                task.cancel()
            }
        }
    }
}
