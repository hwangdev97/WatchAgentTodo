import Foundation

struct TodoFileID: Codable, Hashable, Identifiable {
    let url: URL
    var id: URL { url }
}
