import SwiftUI

struct FloatingTodoView: View {
    @Environment(AppState.self) private var appState

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Compact header
            HStack {
                Text("Todos")
                    .font(.headline)
                Spacer()
                Text("\(appState.completedTodoCount)/\(appState.totalTodoCount)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)

            Divider()

            if appState.monitoredFiles.isEmpty {
                ContentUnavailableView(
                    "No Todos",
                    systemImage: "checklist",
                    description: Text("No todo files found.")
                )
            } else {
                ScrollView {
                    LazyVStack(alignment: .leading, spacing: 0) {
                        ForEach(appState.monitoredFiles) { file in
                            fileSection(file)
                        }
                    }
                }
            }
        }
        .frame(minWidth: 260, minHeight: 200)
    }

    @ViewBuilder
    private func fileSection(_ file: MonitoredFile) -> some View {
        Text(file.displayName)
            .font(.caption)
            .fontWeight(.semibold)
            .foregroundStyle(.secondary)
            .padding(.horizontal, 12)
            .padding(.top, 10)
            .padding(.bottom, 4)

        ForEach(file.items) { item in
            TodoRowView(item: item)
                .padding(.horizontal, 12)
                .padding(.vertical, 2)
        }
    }
}
