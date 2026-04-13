import SwiftUI

struct MainView: View {
    @Environment(AppState.self) private var appState

    var body: some View {
        NavigationSplitView {
            SidebarView()
        } detail: {
            TodoListView()
        }
        .task {
            appState.startWatching()
        }
    }
}
