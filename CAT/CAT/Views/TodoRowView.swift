import SwiftUI

struct TodoRowView: View {
    let item: TodoItem

    var body: some View {
        HStack(alignment: .top, spacing: 8) {
            Image(
                systemName: item.isCompleted
                    ? "checkmark.circle.fill" : "circle"
            )
            .foregroundStyle(item.isCompleted ? .green : .secondary)
            .font(.body)

            Text(item.text)
                .strikethrough(item.isCompleted)
                .foregroundStyle(item.isCompleted ? .secondary : .primary)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.leading, CGFloat(item.indent) * 20)
    }
}
