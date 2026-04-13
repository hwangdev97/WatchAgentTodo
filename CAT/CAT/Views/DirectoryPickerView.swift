import AppKit
import SwiftUI

struct DirectoryPickerButton: View {
    @Environment(AppState.self) private var appState

    var body: some View {
        Button {
            selectDirectory()
        } label: {
            Label("Select Directory", systemImage: "folder")
        }
    }

    private func selectDirectory() {
        let panel = NSOpenPanel()
        panel.canChooseFiles = false
        panel.canChooseDirectories = true
        panel.allowsMultipleSelection = false
        panel.canCreateDirectories = false
        panel.showsHiddenFiles = true
        panel.message = "Choose a directory to monitor for todo.md files"
        panel.prompt = "Monitor"

        if panel.runModal() == .OK, let url = panel.url {
            appState.setWatchedDirectory(url)
        }
    }
}
