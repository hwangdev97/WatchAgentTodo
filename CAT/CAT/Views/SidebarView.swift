import SwiftUI

struct SidebarView: View {
    @Environment(AppState.self) private var appState

    var body: some View {
        @Bindable var appState = appState

        Group {
            if appState.watchedDirectory == nil {
                EmptyStateView(reason: .noDirectory) {
                    selectDirectory()
                }
            } else if appState.monitoredFiles.isEmpty {
                EmptyStateView(reason: .noFiles) {
                    selectDirectory()
                }
            } else {
                List(selection: $appState.selectedFileID) {
                    ForEach(appState.monitoredFiles) { file in
                        SidebarRow(file: file)
                            .tag(file.id)
                    }
                }
            }
        }
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                DirectoryPickerButton()
            }
            ToolbarItem(placement: .primaryAction) {
                Button {
                    appState.toggleFloatingTodos()
                } label: {
                    Label("Floating Todos", systemImage: "pin")
                }
            }
            ToolbarItem(placement: .primaryAction) {
                Button {
                    Task { await appState.refreshAll() }
                } label: {
                    Label("Refresh", systemImage: "arrow.clockwise")
                }
                .disabled(appState.watchedDirectory == nil)
            }
        }
        .navigationTitle("CAT")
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

private struct SidebarRow: View {
    let file: MonitoredFile

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(file.displayName)
                .font(.headline)
                .lineLimit(1)

            HStack(spacing: 12) {
                Label(
                    "\(file.completedCount)/\(file.todoCount)",
                    systemImage: "checklist"
                )
                .font(.caption)
                .foregroundStyle(.secondary)

                if file.errorMessage != nil {
                    Image(systemName: "exclamationmark.triangle.fill")
                        .foregroundStyle(.yellow)
                        .font(.caption)
                }
            }

            Text(file.lastModified, style: .relative)
                .font(.caption2)
                .foregroundStyle(.tertiary)
        }
        .padding(.vertical, 2)
    }
}
