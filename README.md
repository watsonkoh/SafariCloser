# SafariCloser
Safari Auto Tab Closer / Blocker for **iOS, iPadOS and macOS**.

Block a website from the toolbar popup and Safari closes every tab that opens it, including its subdomains. Manage the blacklist on the extension's settings page.

## Project structure

```
SafariCloser.xcodeproj             Xcode project (4 targets, see below)
Shared (App)/                      SwiftUI container app, used by iOS and macOS
  SafariCloserApp.swift
  ContentView.swift                Explains how to turn on the extension (macOS: opens Safari settings)
  Assets.xcassets                  App icon and accent color
Shared (Extension)/
  SafariWebExtensionHandler.swift  Native handler (required by Safari)
  Resources/                       The web extension: manifest.json, background.js, popup, options, ...
iOS (Extension)/Info.plist         NSExtension entry for the iOS extension
macOS (App)/                       macOS app entitlements (App Sandbox)
macOS (Extension)/                 macOS extension Info.plist and entitlements
```

| Target | Platform | Product |
| --- | --- | --- |
| SafariCloser (iOS) | iOS / iPadOS 16+ | App, embeds the iOS extension |
| SafariCloser (macOS) | macOS 13+ | App, embeds the macOS extension |
| SafariCloser Extension (iOS) | iOS / iPadOS 16+ | Safari web extension |
| SafariCloser Extension (macOS) | macOS 13+ | Safari web extension |

Both extensions use the same files in `Shared (Extension)/Resources`. Edit the web extension there only once.

## Build and run

1. Open `SafariCloser.xcodeproj` in Xcode 15 or later.
2. Select each of the 4 targets → **Signing & Capabilities** → choose your **Team**.
   If needed, change the bundle ID `com.yourcompany.SafariCloser`. The extension's ID must remain `<app ID>.Extension`.
3. Pick a scheme and run it:
   - **SafariCloser (macOS)**: run on *My Mac*. Then go to Safari → Settings → Extensions and turn on **Safari Closer**.
     Without a paid developer team, first turn on Safari → Settings → Advanced → *Show features for web developers*, then Develop → *Allow Unsigned Extensions*.
   - **SafariCloser (iOS)**: run on an iPhone/iPad or the simulator. Then go to Settings → Apps → Safari → Extensions → **Safari Closer**, turn it on, and allow it on *All Websites*.

## Quick test on macOS without Xcode

Safari → Settings → Developer → *Add Temporary Extension…* and select `Shared (Extension)/Resources`.

## Adding files to the web extension

When you add a new file to `Shared (Extension)/Resources`, also add it to **both** extension targets in Xcode (File inspector → Target Membership).
