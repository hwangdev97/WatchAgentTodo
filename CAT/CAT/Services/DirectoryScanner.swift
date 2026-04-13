import Foundation

nonisolated struct DirectoryScanner: Sendable {
    func scanForTodoFiles(in directory: URL) -> [URL] {
        let fm = FileManager.default
        guard fm.fileExists(atPath: directory.path) else { return [] }

        let agentDirs = AgentDirectories.knownNames
        var results: [URL] = []
        let enumerator = fm.enumerator(
            at: directory,
            includingPropertiesForKeys: [.isRegularFileKey, .isDirectoryKey, .contentModificationDateKey],
            options: [.skipsPackageDescendants]
        )

        while let fileURL = enumerator?.nextObject() as? URL {
            let name = fileURL.lastPathComponent

            // Only descend into hidden directories that are known agent folders
            if name.hasPrefix(".") {
                let isDir = (try? fileURL.resourceValues(forKeys: [.isDirectoryKey]))?.isDirectory ?? false
                if isDir && !agentDirs.contains(name) {
                    enumerator?.skipDescendants()
                    continue
                }
            }

            if fileURL.isTodoFile {
                results.append(fileURL)
            }
        }

        return results
    }
}
