# ToBid iOS SPM — 5.11.0 PTG 内部验收

在 Xcode 添加 `https://github.com/songgangqiang0619/WindMillSDK-spm.git`（需要私有仓读取权限），选择分支 `codex/qa-tobid-5.11.0-ptg`。本分支未打版本 tag，不代表正式发布。

- `ToBidSDK`：核心三件套（含现有 Sigmob 适配器）。
- `PTGAdapter`：核心 + ToBid PTG 适配器 + 官方 PTGAdFramework `3.0.27`。无需另外添加核心产品。
- `PTGAdapterOnly`：不自动链接官方 SDK；使用方自行集成。此验收优先覆盖完整 PTG 产品。

宿主保留 `$(inherited) -ObjC`，业务使用 `import WindMillSDK`。此次 ToBid PTG 适配器仅有 iOS arm64 真机切片，不支持 PTG 模拟器验收。ToBid 二进制托管于公司 CDN，渠道 SDK 与资源由官方包提供。
