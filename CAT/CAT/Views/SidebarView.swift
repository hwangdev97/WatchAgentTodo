import SwiftUI

struct SidebarView: View {
    @Environment(AppState.self) private var appState
    @Environment(ThemeManager.self) private var themeManager
    @State private var showingThemePicker = false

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
                .scrollContentBackground(themeManager.currentTheme.isCustom ? .hidden : .automatic)
            }
        }
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button {
                    showingThemePicker.toggle()
                } label: {
                    Label("Theme", systemImage: "paintpalette")
                }
                .popover(isPresented: $showingThemePicker) {
                    ThemePickerView()
                }
            }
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
    @Environment(ThemeManager.self) private var themeManager

    var body: some View {
        let theme = themeManager.currentTheme

        VStack(alignment: .leading, spacing: 4) {
            Text(file.displayName)
                .font(.headline)
                .foregroundStyle(theme.primaryText)
                .lineLimit(1)

            HStack(spacing: 12) {
                Label(
                    "\(file.completedCount)/\(file.todoCount)",
                    systemImage: "checklist"
                )
                .font(.caption)
                .foregroundStyle(theme.secondaryText)

                if file.errorMessage != nil {
                    Image(systemName: "exclamationmark.triangle.fill")
                        .foregroundStyle(theme.warningColor)
                        .font(.caption)
                }
            }

            Text(file.lastModified, style: .relative)
                .font(.caption2)
                .foregroundStyle(theme.tertiaryText)
        }
        .padding(.vertical, 2)
    }
}
