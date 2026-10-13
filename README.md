# WindMillSDK

Generated release package. Do not edit manually.

- Package version: 5.10.0-rc.1
- Product: `WindMillSDK`
- Module: `WindMillSDK`
- Binary: https://sdkres.sigmob.cn/specs/WindMillSDK/5.10.0/SDK.zip
- Minimum iOS (verify against SDK support policy): 13.0

INTERNAL RC, not production-approved. ToBid runtime 5.10.0 with built-in Sigmob adapter; optional AdInfo/MaterialInspect plugins excluded. Linker list checked against supplied ToBid-iOS 5.8.0 podspec JSON and current local ToBid-iOS.podspec template; final 5.10.0 release podspec remains to be checked. WebKit/UIKit/Foundation are intentionally linked strongly for the iOS 13 baseline, not an equivalent translation of podspec weak_frameworks. objc links the runtime and does not replace -ObjC. WindSDK package 5.1.6 has runtime 5.1.4. Device minimum iOS 13.0; arm64 Simulator minimum iOS 14.0. Host linking, Archive privacy resources, runtime registration and advertising validation remain required.

## Dependencies

- WindFoundation: exactly 1.12.16
- WindSDK: exactly 5.1.6

Select the `WindMillSDK` product in Xcode, then `import WindMillSDK`.
Binary downloads are hosted separately; private Git access does not secure the binary URL.
App linking, runtime behavior, resources, privacy manifests and license distribution require separate validation.
