import SwiftUI

@main
struct CATApp: App {
    @State private var appState = AppState()

    var body: some Scene {
        WindowGroup {
            MainView()
                .environment(appState)
        }
        .defaultSize(width: 800, height: 600)

        WindowGroup("Todo", for: TodoFileID.self) { $fileID in
            if let fileID {
                TodoDocumentView(fileID: fileID)
                    .environment(appState)
            }
        }
        .defaultSize(width: 500, height: 400)

        MenuBarExtra {
            MenuBarTodoView()
                .environment(appState)
        } label: {
            Label("CAT", systemImage: "checklist")
        }
        .menuBarExtraStyle(.window)
    }
}
