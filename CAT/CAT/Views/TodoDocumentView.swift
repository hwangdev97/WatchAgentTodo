import SwiftUI

struct TodoDocumentView: View {
    let fileID: TodoFileID
    @Environment(AppState.self) private var appState
    @Environment(ThemeManager.self) private var themeManager

    private var file: MonitoredFile? {
        appState.monitoredFiles.first { $0.id == fileID }
    }

    var body: some View {
        let theme = themeManager.currentTheme

        Group {
            if let file {
                List {
                    if let error = file.errorMessage {
                        Section {
                            Label(error, systemImage: "exclamationmark.triangle")
                                .foregroundStyle(theme.errorColor)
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
                .scrollContentBackground(theme.isCustom ? .hidden : .automatic)
                .navigationTitle(file.displayName)
            } else {
                ContentUnavailableView(
                    "File Not Found",
                    systemImage: "doc.questionmark",
                    description: Text("This todo file is no longer being monitored.")
                )
            }
        }
        .themedBackground(theme)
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
