import Foundation

extension URL {
    var isTodoFile: Bool {
        lastPathComponent.lowercased() == "todo.md"
    }

    /// Extracts a human-readable display name from the file path.
    /// Uses the parent directory name as the display name.
    var projectDisplayName: String {
        deletingLastPathComponent().lastPathComponent
    }
}
