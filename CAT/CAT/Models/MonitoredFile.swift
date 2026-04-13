import Foundation

struct MonitoredFile: Identifiable, Hashable {
    static func == (lhs: MonitoredFile, rhs: MonitoredFile) -> Bool {
        lhs.id == rhs.id && lhs.lastModified == rhs.lastModified
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }

    let id: TodoFileID
    var url: URL { id.url }
    var displayName: String
    var items: [TodoItem]
    var lastModified: Date
    var errorMessage: String?

    var todoCount: Int { items.count }
    var completedCount: Int { items.filter(\.isCompleted).count }
    var pendingCount: Int { todoCount - completedCount }
}
