import SwiftUI

struct MainView: View {
    @Environment(AppState.self) private var appState
    @Environment(ThemeManager.self) private var themeManager

    var body: some View {
        NavigationSplitView {
            SidebarView()
                .themedBackground(themeManager.currentTheme, sidebar: true)
        } detail: {
            TodoListView()
                .themedBackground(themeManager.currentTheme)
        }
        .task {
            appState.startWatching()
        }
    }
}
