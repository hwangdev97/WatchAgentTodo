import Foundation

extension URL {
    var isTodoFile: Bool {
        lastPathComponent.lowercased() == "todo.md"
    }

    /// Extracts a human-readable display name from the file path.
    /// For agent directories shows "project (.agent)" format.
    var projectDisplayName: String {
        let parent = deletingLastPathComponent()
        let parentName = parent.lastPathComponent
        if AgentDirectories.knownNames.contains(parentName) {
            let grandparent = parent.deletingLastPathComponent().lastPathComponent
            return "\(grandparent) (\(parentName))"
        }
        return parentName
    }
}
