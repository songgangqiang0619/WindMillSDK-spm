# ToBid iOS SPM — 5.11.0 PTG 内部验收

在 Xcode 添加 `https://github.com/songgangqiang0619/WindMillSDK-spm.git`（需要私有仓读取权限），选择分支 `codex/qa-tobid-5.11.0-ptg`。本分支未打版本 tag，不代表正式发布。

只添加这一个 Git URL。SwiftPM 会同时解析三个核心包：`WindMillSDK`（入口）、`WindFoundation` 1.13.7、`WindSDK` 5.2.1；后两个无需手工添加。已接入同名验收分支的项目，在 Xcode 用 **File → Packages → Update to Latest Package Versions** 更新。

在 App target 中按需选产品：

- `ToBidSDK`：核心三件套（含现有 Sigmob 适配器），不链接 PTG。
- `PTGAdapter`：核心 + ToBid PTG 适配器 + 官方 PTGAdFramework `3.0.27`。无需另外添加核心产品。
- `PTGAdapterOnly`：不自动链接官方 SDK；使用方自行集成。此验收优先覆盖完整 PTG 产品。

即使只选 `ToBidSDK`，Xcode 的包依赖列表仍可能显示官方 PTG 包；解析包不等于把它链接进 App。

宿主保留 `$(inherited) -ObjC`，业务使用 `import WindMillSDK`。此次 ToBid PTG 适配器仅有 iOS arm64 真机切片，不支持 PTG 模拟器验收。ToBid 二进制托管于公司 CDN，渠道 SDK 与资源由官方包提供。
