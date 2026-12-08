import SwiftUI

/// Container app for the Safari Closer web extension (iOS and macOS).
/// Its only job is to ship the extension and explain how to turn it on.
@main
struct SafariCloserApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
