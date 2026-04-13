import SwiftUI

struct EmptyStateView: View {
    enum Reason {
        case noDirectory
        case noFiles
        case noSelection
    }

    let reason: Reason
    var onSelectDirectory: (() -> Void)?

    var body: some View {
        switch reason {
        case .noDirectory:
            ContentUnavailableView {
                Label("No Directory Selected", systemImage: "folder.badge.questionmark")
            } description: {
                Text("Choose a directory to monitor for todo.md files.")
            } actions: {
                if let action = onSelectDirectory {
                    Button("Select Directory", action: action)
                        .buttonStyle(.borderedProminent)
                }
            }

        case .noFiles:
            ContentUnavailableView {
                Label("No Todo Files Found", systemImage: "doc.text.magnifyingglass")
            } description: {
                Text("No todo.md files were found in the monitored directory.")
            } actions: {
                if let action = onSelectDirectory {
                    Button("Change Directory", action: action)
                }
            }

        case .noSelection:
            ContentUnavailableView {
                Label("No File Selected", systemImage: "checklist")
            } description: {
                Text("Select a file from the sidebar to view its todos.")
            }
        }
    }
}
