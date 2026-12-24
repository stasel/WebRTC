# WebRTC Binaries for iOS, macOS, tvOS and visionOS
[![Latest version](https://img.shields.io/github/v/release/stasel/webrtc)](https://github.com/stasel/WebRTC/releases)
[![Cocoapods](https://img.shields.io/cocoapods/v/WebRTC-lib)](https://cocoapods.org/pods/WebRTC-lib)
[![Release Date](https://img.shields.io/github/release-date/stasel/webrtc)](https://github.com/stasel/WebRTC/releases)
[![GitHub Actions Workflow Status](https://img.shields.io/github/actions/workflow/status/stasel/WebRTC/webrtc-release.yml?branch=latest&label=Release%20job)](https://github.com/stasel/WebRTC/actions/workflows/webrtc-release.yml)
[![Total Downloads](https://img.shields.io/github/downloads/stasel/webrtc/total)](https://github.com/stasel/WebRTC/releases)


This repository contains a community-driven distribution of WebRTC framework binaries for iOS, macOS, tvOS and visionOS.

Since version M80, Google has [deprecated](https://groups.google.com/g/discuss-webrtc/c/Ozvbd0p7Q1Y/m/M4WN2cRKCwAJ?pli=1) their mobile binary libraries distributions (Was officially using the [GoogleWebRTC pod](https://cocoapods.org/pods/GoogleWebRTC)). To get the most up to date WebRTC library, you can compile it on your own, or you can use precompiled binaries from here or other sources.

## 📦 Releases
The binary releases correspond with official Chromium releases and branches as specified in the [Chromium dashboard](https://chromiumdash.appspot.com/branches).

## 💡 Things to know
* All binaries in this repository are compiled from the official WebRTC [source code](https://webrtc.googlesource.com/src/) .
* No modifications are made to the source code or the output binaries, except for [two small patches](scripts/patches) that are needed to build for tvOS and visionOS.
* The build process is open source using GitHub actions.
* Dynamic framework (xcframework format) which contains multiple binaries for iOS, macOS, tvOS and visionOS.
* Added support for extra encodings: VP9, H264 and AV1.
* H.265 / HEVC: the SDP negotiation and RTP packetization layer is compiled but WebRTC ships no HEVC encoder or decoder for Apple platforms.
* dSYM files are included in case you need them. You can download them from the [releases page](https://github.com/stasel/WebRTC/releases). *(Available from version M152).*
* tvOS and visionOS are supported from version M160. The camera and file capturers (`RTCCameraVideoCapturer`, `RTCCameraPreviewView` and `RTCFileVideoCapturer`) are not included on these platforms.
* An Apple TV has no microphone of its own, and WebRTC does not play audio without one by default. To fix this, create the `RTCPeerConnectionFactory` with your own `RTCAudioDevice`.
* There is no x86_64 binary for the visionOS simulator. If a simulator build fails for x86_64, set `EXCLUDED_ARCHS[sdk=xrsimulator*] = x86_64` in your project (with CocoaPods, also in the Pods project).

## 📢 Requirements
* iOS 15+
* macOS 12+
* macOS Catalyst 11.0+
* tvOS 17+
* visionOS 1+

## 📀 Binaries included
| **Platform / arch** | arm64  | x86_x64 |
|---------------------|--------|---------|
| **iOS (device)**    |   ✅   |   N/A   |
| **iOS (simulator)** |   ✅   |    ✅   |
| **macOS**           |   ✅   |    ✅   |
| **macOS Catalyst**  |   ✅   |    ✅   | 
| **tvOS (device)**   |   ✅   |   N/A   |
| **tvOS (simulator)** |   ✅   |    ✅   |
| **visionOS (device)** |   ✅   |   N/A   |
| **visionOS (simulator)** |   ✅   |    ❌   |

*Looking for 32 bit binaries? Please use [Version M94](https://github.com/stasel/WebRTC/releases/tag/94.0.0) or lower*

## 🚚 Installation

### Swift package manager
Xcode has a built-in support for Swift package manager. You can easily add the package by selecting File > Swift Packages > Add Package Dependency. Read more in [Apple documentation](https://developer.apple.com/documentation/xcode/adding_package_dependencies_to_your_app).

Or, you can add the following dependency to your `Package.swift` file:
```swift
dependencies: [
    .package(url: "https://github.com/stasel/WebRTC.git", .upToNextMajor(from: "159.0.0"))
]
```

Use the `latest` branch to get the most up to date binary:

```swift
dependencies: [
    .package(url: "https://github.com/stasel/WebRTC.git", branch: "latest")
]
```

### Cocoapods
Add the following line to your `Podfile`:
```
pod 'WebRTC-lib'
```

And then run 
```
pod install
````
CocoaPods trunk is [read-only](https://blog.cocoapods.org/CocoaPods-Specs-Repo/) and its last version is M158, without tvOS and visionOS. For newer versions, use the podspec from this repository instead. Replace `latest` with a release tag to stay on one version:
```
pod 'WebRTC-lib', :podspec => 'https://raw.githubusercontent.com/stasel/WebRTC/latest/WebRTC-lib.podspec'
```

Read more about Cocoapods: https://cocoapods.org

### Carthage

Add the following dependency to the `Cartfile` in your project:
```
binary "https://raw.githubusercontent.com/stasel/WebRTC/latest/WebRTC.json"
```
Then update the dependencies using the following command:
```
carthage update --use-xcframeworks
```
And finally, add the xcframework located in `./Carthage/Build/WebRTC.xcframework` to your target(s) embedded frameworks.

Read more about Carthage: https://github.com/Carthage/Carthage

### Manual
1. Download the framework from the [releases](https://github.com/stasel/WebRTC/releases) section.
2. Unzip the file.
3. Add the xcframework to your target(s) embedded frameworks.


## 👷 Usage
To import WebRTC to your code add the following import statement
```swift
import WebRTC
```

If you wish to see how to use WebRTC I highly recommend checking out my WebRTC demo iOS app: https://github.com/stasel/WebRTC-iOS


## 🛠 Compile your own WebRTC Frameworks
If you wish to compile your own WebRTC binary framework, please refer to the following official guide:
https://webrtc.googlesource.com/src/+/refs/heads/main/docs/native-code/ios/README.md

You can also take a look at the [build script](scripts/build.sh) I created for more details.

## 📃 Licenses
* Build scripts (this repository): `BSD 3-Clause License`
* WebRTC License: https://webrtc.org/support/license
