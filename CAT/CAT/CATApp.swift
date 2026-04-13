import SwiftUI

@main
struct CATApp: App {
    @State private var appState = AppState()
    @State private var themeManager = ThemeManager()

    var body: some Scene {
        WindowGroup {
            MainView()
                .environment(appState)
                .environment(themeManager)
                .tint(themeManager.currentTheme.tintColor)
        }
        .defaultSize(width: 800, height: 600)

        WindowGroup("Todo", for: TodoFileID.self) { $fileID in
            if let fileID {
                TodoDocumentView(fileID: fileID)
                    .environment(appState)
                    .environment(themeManager)
                    .tint(themeManager.currentTheme.tintColor)
            }
        }
        .defaultSize(width: 500, height: 400)

        MenuBarExtra {
            MenuBarTodoView()
                .environment(appState)
                .environment(themeManager)
                .tint(themeManager.currentTheme.tintColor)
        } label: {
            Label("CAT", systemImage: "checklist")
        }
        .menuBarExtraStyle(.window)
    }
}
