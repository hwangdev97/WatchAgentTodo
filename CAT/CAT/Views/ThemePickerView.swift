import SwiftUI

struct ThemePickerView: View {
    @Environment(ThemeManager.self) private var themeManager

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Theme")
                .font(.headline)
                .foregroundStyle(themeManager.currentTheme.primaryText)

            LazyVGrid(columns: [GridItem(.adaptive(minimum: 90))], spacing: 10) {
                ForEach(AppTheme.allCases) { theme in
                    ThemeCard(
                        theme: theme,
                        isSelected: theme == themeManager.currentTheme
                    )
                    .onTapGesture {
                        withAnimation(.easeInOut(duration: 0.25)) {
                            themeManager.currentTheme = theme
                        }
                    }
                }
            }
        }
        .padding()
        .frame(width: 280)
    }
}

private struct ThemeCard: View {
    let theme: AppTheme
    let isSelected: Bool

    var body: some View {
        VStack(spacing: 6) {
            RoundedRectangle(cornerRadius: 8)
                .fill(theme.backgroundColor == .clear
                      ? Color(.windowBackgroundColor)
                      : theme.backgroundColor)
                .frame(height: 48)
                .overlay {
                    HStack(spacing: 4) {
                        Circle()
                            .fill(theme.accentColor)
                            .frame(width: 10, height: 10)
                        Circle()
                            .fill(theme.completedColor)
                            .frame(width: 10, height: 10)
                        Circle()
                            .fill(theme.pendingBadgeColor)
                            .frame(width: 10, height: 10)
                    }
                }
                .overlay {
                    RoundedRectangle(cornerRadius: 8)
                        .strokeBorder(
                            isSelected ? theme.accentColor : Color.gray.opacity(0.3),
                            lineWidth: isSelected ? 2 : 1
                        )
                }

            Text(theme.displayName)
                .font(.caption)
                .foregroundStyle(isSelected ? theme.accentColor : .secondary)

            Image(systemName: theme.iconName)
                .font(.caption2)
                .foregroundStyle(isSelected ? theme.accentColor : .secondary)
        }
        .padding(6)
        .contentShape(Rectangle())
    }
}
