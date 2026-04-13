import Foundation

nonisolated struct DirectoryScanner: Sendable {
    func scanForTodoFiles(in directory: URL) -> [URL] {
        let fm = FileManager.default
        guard fm.fileExists(atPath: directory.path) else { return [] }

        var results: [URL] = []
        let enumerator = fm.enumerator(
            at: directory,
            includingPropertiesForKeys: [.isRegularFileKey, .contentModificationDateKey],
            options: [.skipsHiddenFiles, .skipsPackageDescendants]
        )

        while let fileURL = enumerator?.nextObject() as? URL {
            if fileURL.isTodoFile {
                results.append(fileURL)
            }
        }

        return results
    }
}
