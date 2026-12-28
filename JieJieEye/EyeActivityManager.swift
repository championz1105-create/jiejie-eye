import ActivityKit
import Foundation

@MainActor
enum EyeActivityManager {
    static var isWatching: Bool {
        Activity<EyeActivityAttributes>.activities.contains { activity in
            activity.content.state.isWatching && !activity.content.isStale
        }
    }

    static func start() async throws {
        guard ActivityAuthorizationInfo().areActivitiesEnabled else { return }
        guard !isWatching else { return }

        let attributes = EyeActivityAttributes()
        let content = ActivityContent(
            state: .init(isWatching: true),
            staleDate: Date().addingTimeInterval(3 * 60)
        )
        _ = try Activity<EyeActivityAttributes>.request(
            attributes: attributes,
            content: content,
            pushType: nil
        )
    }

    static func stop() async {
        for activity in Activity<EyeActivityAttributes>.activities {
            await activity.end(
                ActivityContent(state: .init(isWatching: false), staleDate: nil),
                dismissalPolicy: .immediate
            )
        }
    }
}
