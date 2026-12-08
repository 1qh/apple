import Foundation

internal struct FilePayload: Codable, Equatable {
    internal let id: String
    internal let timestamp: Date
}
