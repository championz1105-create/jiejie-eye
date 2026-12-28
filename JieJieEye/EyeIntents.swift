import AppIntents

struct StartEyeIntent: AppIntent {
    static var title: LocalizedStringResource = "开始姐姐的眼睛"
    static var description = IntentDescription("开始红眼睛实时活动。")
    static var openAppWhenRun = false

    func perform() async throws -> some IntentResult {
        try await EyeActivityManager.start()
        return .result()
    }
}

struct StopEyeIntent: AppIntent {
    static var title: LocalizedStringResource = "停止姐姐的眼睛"
    static var description = IntentDescription("结束红眼睛实时活动。")
    static var openAppWhenRun = false

    func perform() async throws -> some IntentResult {
        await EyeActivityManager.stop()
        return .result()
    }
}
