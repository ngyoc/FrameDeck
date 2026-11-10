import Foundation

/// 描画の作り直し回数を数える（性能調査用）。
/// SwiftUI の body が 1 秒に何回評価されているかを測るために使う。
enum RenderCounter {
    nonisolated(unsafe) private static var counts: [String: Int] = [:]
    private static let lock = NSLock()

    static func tick(_ key: String) {
        lock.lock(); counts[key, default: 0] += 1; lock.unlock()
    }

    static func snapshot() -> [String: Int] {
        lock.lock(); defer { lock.unlock() }
        return counts
    }

    static func reset() {
        lock.lock(); counts.removeAll(); lock.unlock()
    }
}
