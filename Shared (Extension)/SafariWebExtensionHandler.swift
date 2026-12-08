import SafariServices
import os.log

/// Native side of the web extension. Receives messages sent with
/// `browser.runtime.sendNativeMessage` and echoes them back.
/// Safari Closer does not use native messaging today, but Safari requires
/// a principal class for every web extension.
class SafariWebExtensionHandler: NSObject, NSExtensionRequestHandling {

    func beginRequest(with context: NSExtensionContext) {
        let request = context.inputItems.first as? NSExtensionItem

        let message: Any?
        if #available(iOS 17.0, macOS 14.0, *) {
            message = request?.userInfo?[SFExtensionMessageKey]
        } else {
            message = request?.userInfo?["message"]
        }

        os_log(.default, "Received native message: %@", String(describing: message))

        let response = NSExtensionItem()
        if #available(iOS 17.0, macOS 14.0, *) {
            response.userInfo = [SFExtensionMessageKey: ["echo": message]]
        } else {
            response.userInfo = ["message": ["echo": message]]
        }

        context.completeRequest(returningItems: [response], completionHandler: nil)
    }
}
