import ActivityKit
import SwiftUI
import WidgetKit

struct EyeLiveActivityWidget: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: EyeActivityAttributes.self) { context in
            Group {
                if context.state.isWatching && !context.isStale {
                    EyeDrawing().frame(width: 112, height: 76)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .padding(.vertical, 8)
            .activityBackgroundTint(.black)
            .activitySystemActionForegroundColor(.white)
        } dynamicIsland: { context in
            DynamicIsland {
                DynamicIslandExpandedRegion(.center) {
                    if context.state.isWatching && !context.isStale {
                        EyeDrawing().frame(width: 96, height: 64)
                    }
                }
            } compactLeading: {
                if context.state.isWatching && !context.isStale {
                    EyeDrawing().frame(width: 30, height: 22)
                }
            } compactTrailing: {
                EmptyView()
            } minimal: {
                if context.state.isWatching && !context.isStale {
                    EyeDrawing().frame(width: 24, height: 18)
                }
            }
            .keylineTint(.red)
        }
    }
}

@main
struct JieJieEyeWidgetBundle: WidgetBundle {
    var body: some Widget { EyeLiveActivityWidget() }
}
