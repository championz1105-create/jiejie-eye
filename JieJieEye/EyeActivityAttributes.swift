import ActivityKit

struct EyeActivityAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        var isWatching: Bool
    }
}
