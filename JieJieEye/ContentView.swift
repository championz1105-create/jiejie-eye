import SwiftUI

struct ContentView: View {
    @State private var watching = EyeActivityManager.isWatching
    @State private var refreshTask: Task<Void, Never>?

    var body: some View {
        VStack(spacing: 30) {
            EyeDrawing().frame(width: 220, height: 160)
            Text(watching ? "在看" : "没在看")
                .font(.title2.weight(.semibold))
                .foregroundStyle(.white)
            HStack(spacing: 18) {
                Button("开始") { Task { await startWatching() } }
                    .buttonStyle(.borderedProminent)
                    .tint(.red)
                Button("停止") { Task { await stopWatching() } }
                    .buttonStyle(.bordered)
                    .tint(.white)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(red: 0.035, green: 0.035, blue: 0.045).ignoresSafeArea())
        .preferredColorScheme(.dark)
        .onOpenURL(perform: handleURL)
        .onAppear {
            refreshTask = Task {
                while !Task.isCancelled {
                    watching = EyeActivityManager.isWatching
                    try? await Task.sleep(for: .seconds(5))
                }
            }
        }
        .onDisappear { refreshTask?.cancel() }
    }

    private func handleURL(_ url: URL) {
        guard url.scheme?.lowercased() == "jiejieeye" else { return }
        switch url.host?.lowercased() {
        case "start": Task { await startWatching() }
        case "stop": Task { await stopWatching() }
        default: break
        }
    }

    private func startWatching() async {
        do { try await EyeActivityManager.start() }
        catch { print("Could not start Live Activity: \(error)") }
        watching = EyeActivityManager.isWatching
    }

    private func stopWatching() async {
        await EyeActivityManager.stop()
        watching = false
    }
}
