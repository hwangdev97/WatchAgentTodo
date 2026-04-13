import SwiftUI

struct EmptyStateView: View {
    enum Reason {
        case noDirectory
        case noFiles
        case noSelection
    }

    let reason: Reason
    var onSelectDirectory: (() -> Void)?
    @Environment(ThemeManager.self) private var themeManager

    var body: some View {
        let theme = themeManager.currentTheme

        switch reason {
        case .noDirectory:
            ContentUnavailableView {
                Label("No Directory Selected", systemImage: "folder.badge.questionmark")
                    .foregroundStyle(theme.primaryText)
            } description: {
                Text("Choose a directory to monitor for todo.md files.")
                    .foregroundStyle(theme.secondaryText)
            } actions: {
                if let action = onSelectDirectory {
                    if theme.isCustom {
                        Button("Select Directory", action: action)
                            .buttonStyle(ThemedProminentButtonStyle(theme: theme))
                    } else {
                        Button("Select Directory", action: action)
                            .buttonStyle(.borderedProminent)
                    }
                }
            }

        case .noFiles:
            ContentUnavailableView {
                Label("No Todo Files Found", systemImage: "doc.text.magnifyingglass")
                    .foregroundStyle(theme.primaryText)
            } description: {
                Text("No todo.md files were found in the monitored directory.")
                    .foregroundStyle(theme.secondaryText)
            } actions: {
                if let action = onSelectDirectory {
                    if theme.isCustom {
                        Button("Change Directory", action: action)
                            .buttonStyle(ThemedButtonStyle(theme: theme))
                    } else {
                        Button("Change Directory", action: action)
                    }
                }
            }

        case .noSelection:
            ContentUnavailableView {
                Label("No File Selected", systemImage: "checklist")
                    .foregroundStyle(theme.primaryText)
            } description: {
                Text("Select a file from the sidebar to view its todos.")
                    .foregroundStyle(theme.secondaryText)
            }
        }
    }
}
