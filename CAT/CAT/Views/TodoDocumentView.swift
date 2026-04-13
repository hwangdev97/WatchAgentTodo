import SwiftUI

struct TodoDocumentView: View {
    let fileID: TodoFileID
    @Environment(AppState.self) private var appState

    private var file: MonitoredFile? {
        appState.monitoredFiles.first { $0.id == fileID }
    }

    var body: some View {
        Group {
            if let file {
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
                        Text("\(file.completedCount)/\(file.todoCount) completed")
                    }
                }
                .navigationTitle(file.displayName)
            } else {
                ContentUnavailableView(
                    "File Not Found",
                    systemImage: "doc.questionmark",
                    description: Text("This todo file is no longer being monitored.")
                )
            }
        }
        .toolbar {
            if let file {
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
}
