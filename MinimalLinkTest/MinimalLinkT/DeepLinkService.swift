// MinimalLinkTest/DeepLinkService.swift
import Foundation

// 1. An enum to represent the different types of deep links our app can handle.
enum DeepLink {
    case profile(userID: String)
    case invite(token: String)
}

// 2. A notification name we can use to broadcast that a deep link has been processed.
extension Notification.Name {
    static let deepLinkReady = Notification.Name("deepLinkReady")
}

// 3. The service class that will handle the deep link logic.
class DeepLinkService: ObservableObject {
    // 4. A property to hold the pending deep link.
    private var pendingDeepLink: DeepLink?

    // 5. This function is called by the app's entry point when a Universal Link is received.
    func handleDeepLink(_ url: URL) {
        // 6. Use URLComponents to parse the incoming URL.
        guard let components = URLComponents(url: url, resolvingAgainstBaseURL: true),
              let queryItems = components.queryItems else {
            return
        }

        // 7. Check the path to determine the type of link.
        if components.path.contains("/profile") {
            // 8. Find the 'userID' query item.
            if let userIDItem = queryItems.first(where: { $0.name == "userID" }) {
                pendingDeepLink = .profile(userID: userIDItem.value ?? "")
            }
        } else if components.path.contains("/invite") {
            // 9. Find the 'token' query item.
            if let tokenItem = queryItems.first(where: { $0.name == "token" }) {
                pendingDeepLink = .invite(token: tokenItem.value ?? "")
            }
        }

        // 10. Post a notification to let the UI know that a deep link is ready to be handled.
        NotificationCenter.default.post(name: .deepLinkReady, object: nil)
    }

    // 11. A function for the UI to call to retrieve and clear the pending deep link.
    func getPendingDeepLink() -> DeepLink? {
        let link = pendingDeepLink
        pendingDeepLink = nil // Clear the link after it's been retrieved
        return link
    }
}
