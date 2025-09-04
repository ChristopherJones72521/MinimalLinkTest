// MinimalLinkTest/MinimalLinkTestApp.swift
import SwiftUI

@main
struct MinimalLinkTestApp: App {
    let deepLinkService = DeepLinkService()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(deepLinkService)
                .onContinueUserActivity(NSUserActivityTypeBrowsingWeb, perform: { userActivity in
                    guard let url = userActivity.webpageURL else {
                        return
                    }
                    deepLinkService.handleDeepLink(url)
                })
        }
    }
}
