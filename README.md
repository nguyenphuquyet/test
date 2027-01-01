# JiuXiaoCheck iOS

SwiftUI demo app. Its terminal and progress display are decorative simulations only; it does not inspect or modify iCloud, Apple IDs, Activation Lock, or device data.

## Build with GitHub Actions

1. Create a GitHub repository and push these files to `main` (or `master`).
2. Open the repository's **Actions** tab.
3. The `iOS Build` workflow runs on push, pull request, or manual dispatch.
4. When it succeeds, open the workflow run and download the `JiuXiaoCheck-iOS-Simulator` artifact.

The artifact is a simulator `.app` bundle packaged as ZIP. It is not a signed IPA and cannot be installed directly on a physical iPhone. A device IPA requires Apple code-signing credentials and a provisioning profile.

## Local build

Install Xcode and XcodeGen, then run:

```sh
xcodegen generate
xcodebuild -project JiuXiaoCheck.xcodeproj -scheme JiuXiaoCheck -destination 'generic/platform=iOS Simulator' CODE_SIGNING_ALLOWED=NO build
```
