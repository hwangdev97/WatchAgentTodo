import SwiftUI

struct TodoListView: View {
    @Environment(AppState.self) private var appState
    @Environment(\.openWindow) private var openWindow

    var body: some View {
        Group {
            if let file = appState.selectedFile {
                fileContent(file)
            } else {
                EmptyStateView(reason: .noSelection)
            }
        }
    }

    @ViewBuilder
    private func fileContent(_ file: MonitoredFile) -> some View {
        List {
            if let error = file.errorMessage {
                Section {
                    Label(error, systemImage: "exclamationmark.triangle")
                        .foregroundStyle(.red)
                }
            }

            Section {
                ForEach(file.items) { item in
                    TodoRowView(item: item)
                }
            } header: {
                HStack {
                    Text("\(file.completedCount)/\(file.todoCount) completed")
                    Spacer()
                    Text(file.url.path)
                        .font(.caption2)
                        .foregroundStyle(.tertiary)
                        .lineLimit(1)
                        .truncationMode(.head)
                }
            }
        }
        .navigationTitle(file.displayName)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button {
                    openWindow(value: file.id)
                } label: {
                    Label("Open in Window", systemImage: "rectangle.on.rectangle")
                }
            }
            ToolbarItem(placement: .primaryAction) {
                Button {
                    NSWorkspace.shared.selectFile(
                        file.url.path,
                        inFileViewerRootedAtPath: file.url.deletingLastPathComponent().path
                    )
                } label: {
                    Label("Show in Finder", systemImage: "folder")
                }
            }
        }
    }
}
