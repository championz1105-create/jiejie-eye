# 姐姐的眼睛

一个可在 iOS 17 及以上运行的 SwiftUI App，使用 ActivityKit 和 WidgetKit 展示纯红眼睛 Live Activity，并提供 URL scheme 与 App Intents 开关控制。

## 工程结构

- `JieJieEye.xcodeproj`：包含主 App（`com.jiejie.eye`）和 Widget Extension（`com.jiejie.eye.widget`）两个 target。
- `JieJieEye/`：SwiftUI 主界面、活动状态管理、App Intents、URL scheme 与 App 图标资源。
- `JieJieEyeWidget/`：灵动岛和锁屏 Live Activity Widget。
- `EyeActivityAttributes`、`EyeDrawing` 同时编入 App 与 Extension，以便两端共享活动数据定义和眼睛图形。

## 编译与签名安装

1. 在 macOS 上用 Xcode 打开 `JieJieEye.xcodeproj`。
2. 选择 `JieJieEye` scheme 和 iPhone 运行目标。首次使用时，在主 App 与 Widget Extension 的 **Signing & Capabilities** 中选择你的 Personal Team（Apple ID），让 Xcode 自动签名。
3. 部署目标是 iOS 17。将 iPhone 连接到 Mac，选择设备并运行。首次运行后，在系统设置允许实时活动。
4. 免费 Apple ID 的个人开发签名通常有效 7 天；到期后需重新签名安装。也可用 AltStore 或 Sideloadly 将 Xcode 导出的 IPA 侧载到设备，具体流程按对应工具当前版本操作。

在非 macOS 环境无法执行 Xcode/iOS SDK 编译；该工程应在 macOS Xcode 中打开构建。

## 使用

主界面提供「开始」「停止」按钮。开始会创建一个没有推送 token 的本地 Live Activity，停止会立即结束所有本 App 的该类活动。重复开始不会再创建活动；没有活动时停止也安全。

URL scheme：

- `jiejieeye://start`：开始活动
- `jiejieeye://stop`：结束活动

可从快捷指令的「打开 URL」动作调用，也可由其他 App 通过系统 URL 打开机制触发。URL 启动 App；若要后台调用，请使用下方 App Intent。

App Intents：

- `StartEyeIntent`（快捷指令中显示为「开始姐姐的眼睛」）
- `StopEyeIntent`（显示为「停止姐姐的眼睛」）

两个 Intent 设置了 `openAppWhenRun = false`，由快捷指令直接执行，不主动打开主界面。

## 过期行为

活动创建时设置 `staleDate = 当前时间 + 3 分钟`。系统到期后会将活动标记为 stale，Widget 依据 `context.isStale` 隐藏眼睛，主界面状态也会显示为「没在看」。ActivityKit 的 `staleDate` 本身不会结束或移除 Live Activity；活动记录可能仍留在系统界面，直到用户停止或系统清理。这里按要求使用 staleDate 作为未收到 stop 时的视觉过期机制。
