import Foundation

struct TodoItem: Identifiable, Hashable {
    let id = UUID()
    var text: String
    var isCompleted: Bool
    var indent: Int
    var lineNumber: Int
}
