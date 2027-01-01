# JiuXiaoCheck — GitHub Actions unsigned IPA

This repository configuration builds the SwiftUI app for a physical iOS device target with code signing disabled, then packages the `.app` into an `.ipa` archive.

## Build
1. Create a GitHub repository and upload these files.
2. Push to `main`/`master`, open a pull request, or run **Actions → Build unsigned IPA → Run workflow**.
3. When the workflow succeeds, open the run and download the `JiuXiaoCheck-unsigned-IPA` artifact.

## Important: unsigned IPA limitations
- The generated IPA is **not signed** and cannot normally be installed or launched on an iPhone/iPad as-is.
- It is an unsigned packaging artifact for later signing with a valid Apple Developer signing identity and provisioning profile.
- No certificate, private key, provisioning profile, or Apple account credentials are included.
- The app's existing SwiftUI behavior is a visual/demo effect; this workflow does not add iCloud or Activation Lock functionality.

The bundle identifier is currently `com.example.JiuXiaoCheck`. Change it in `project.yml` before signing for distribution.
