import SwiftUI

struct ThemedBackground: ViewModifier {
    let theme: AppTheme
    var useSidebarColor: Bool = false

    func body(content: Content) -> some View {
        if theme.isCustom {
            content
                .background {
                    ZStack {
                        (useSidebarColor ? theme.sidebarColor : theme.backgroundColor)
                            .ignoresSafeArea()

                        if let imageName = theme.backgroundImageName {
                            Image(imageName)
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .opacity(0.12)
                                .ignoresSafeArea()
                        }
                    }
                }
        } else {
            content
        }
    }
}

extension View {
    func themedBackground(_ theme: AppTheme, sidebar: Bool = false) -> some View {
        modifier(ThemedBackground(theme: theme, useSidebarColor: sidebar))
    }
}
