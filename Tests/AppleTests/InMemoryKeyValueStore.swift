@testable import Apple
import Synchronization

internal final class InMemoryKeyValueStore: KeyValueStore {
    internal let values = Mutex([String: String]())

    internal func string(forKey key: String) -> String? {
        values.withLock { $0[key] }
    }

    internal func setString(_ value: String, forKey key: String) {
        values.withLock { $0[key] = value }
    }

    internal func removeObject(forKey key: String) {
        values.withLock { _ = $0.removeValue(forKey: key) }
    }
}
