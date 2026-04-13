import SwiftUI

struct TodoRowView: View {
    let item: TodoItem
    @Environment(ThemeManager.self) private var themeManager

    var body: some View {
        let theme = themeManager.currentTheme

        HStack(alignment: .top, spacing: 8) {
            Image(
                systemName: item.isCompleted
                    ? "checkmark.circle.fill" : "circle"
            )
            .foregroundStyle(item.isCompleted ? theme.completedColor : theme.secondaryText)
            .font(.body)

            Text(item.text)
                .strikethrough(item.isCompleted)
                .foregroundStyle(item.isCompleted ? theme.secondaryText : theme.primaryText)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.leading, CGFloat(item.indent) * 20)
    }
}
