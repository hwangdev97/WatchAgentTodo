import SwiftUI

struct MenuBarTodoView: View {
    @Environment(AppState.self) private var appState
    @Environment(ThemeManager.self) private var themeManager
    @Environment(\.openWindow) private var openWindow

    var body: some View {
        let theme = themeManager.currentTheme

        VStack(alignment: .leading, spacing: 8) {
            // Summary header
            HStack {
                Text("CAT")
                    .font(.headline)
                    .foregroundStyle(theme.primaryText)
                Spacer()
                if appState.totalTodoCount > 0 {
                    Text("\(appState.completedTodoCount)/\(appState.totalTodoCount)")
                        .font(.caption)
                        .foregroundStyle(theme.secondaryText)
                }
            }

            Divider()

            if appState.monitoredFiles.isEmpty {
                Text("No todo files found")
                    .font(.caption)
                    .foregroundStyle(theme.secondaryText)
                    .padding(.vertical, 4)
            } else {
                ScrollView {
                    VStack(alignment: .leading, spacing: 6) {
                        ForEach(appState.monitoredFiles) { file in
                            menuBarFileRow(file)
                        }
                    }
                }
                .frame(maxHeight: 300)
            }

            Divider()

            HStack {
                Button("Open CAT") {
                    NSApp.activate(ignoringOtherApps: true)
                }
                .buttonStyle(.borderless)

                Button {
                    appState.toggleFloatingTodos()
                } label: {
                    Image(systemName: "pin")
                }
                .buttonStyle(.borderless)
                .help("Floating Todos")

                Spacer()

                Button {
                    Task { await appState.refreshAll() }
                } label: {
                    Image(systemName: "arrow.clockwise")
                }
                .buttonStyle(.borderless)
            }
        }
        .padding(12)
        .frame(width: 280)
        .themedBackground(theme)
    }

    @ViewBuilder
    private func menuBarFileRow(_ file: MonitoredFile) -> some View {
        let theme = themeManager.currentTheme

        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text(file.displayName)
                    .font(.subheadline)
                    .foregroundStyle(theme.primaryText)
                    .lineLimit(1)

                Text("\(file.completedCount)/\(file.todoCount) completed")
                    .font(.caption2)
                    .foregroundStyle(theme.secondaryText)
            }

            Spacer()

            if file.pendingCount > 0 {
                Text("\(file.pendingCount)")
                    .font(.caption)
                    .fontWeight(.medium)
                    .padding(.horizontal, 6)
                    .padding(.vertical, 2)
                    .background(theme.pendingBadgeColor.opacity(0.15))
                    .foregroundStyle(theme.pendingBadgeColor)
                    .clipShape(Capsule())
            } else {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundStyle(theme.completedColor)
                    .font(.caption)
            }
        }
        .padding(.vertical, 2)
    }
}
