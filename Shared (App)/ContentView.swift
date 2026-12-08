import SwiftUI
#if os(macOS)
import AppKit
import SafariServices
#endif

struct ContentView: View {
    #if os(macOS)
    @State private var extensionState = "Checking extension status…"

    /// The extension's bundle ID is always the app's bundle ID + ".Extension".
    private var extensionBundleIdentifier: String {
        (Bundle.main.bundleIdentifier ?? "") + ".Extension"
    }
    #endif

    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "xmark.shield")
                .font(.system(size: 56))
                .foregroundStyle(.tint)

            Text("Safari Closer")
                .font(.largeTitle.bold())

            Text("Automatically closes Safari tabs on websites you block.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)

            #if os(macOS)
            Text(extensionState)
                .multilineTextAlignment(.center)

            Button("Quit and Open Safari Extension Settings…", action: openSafariSettings)
                .buttonStyle(.borderedProminent)
            #else
            Text("To turn it on, open the Settings app → Apps → Safari → Extensions → Safari Closer. Turn it on and allow it on all websites.")
                .multilineTextAlignment(.center)
            #endif
        }
        .padding(32)
        #if os(macOS)
        .frame(minWidth: 460, minHeight: 320)
        .task { refreshExtensionState() }
        #endif
    }

    #if os(macOS)
    private func refreshExtensionState() {
        SFSafariExtensionManager.getStateOfSafariExtension(withIdentifier: extensionBundleIdentifier) { state, _ in
            DispatchQueue.main.async {
                switch state?.isEnabled {
                case true?:
                    extensionState = "Safari Closer's extension is on. You can turn it off in Safari Settings → Extensions."
                case false?:
                    extensionState = "Safari Closer's extension is off. You can turn it on in Safari Settings → Extensions."
                case nil:
                    extensionState = "You can turn on Safari Closer's extension in Safari Settings → Extensions."
                }
            }
        }
    }

    private func openSafariSettings() {
        SFSafariApplication.showPreferencesForExtension(withIdentifier: extensionBundleIdentifier) { _ in
            DispatchQueue.main.async { NSApp.terminate(nil) }
        }
    }
    #endif
}

#Preview {
    ContentView()
}
