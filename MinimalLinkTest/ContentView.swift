// MinimalLinkTest/ContentView.swift
import SwiftUI

struct ContentView: View {
    // 1. Get the DeepLinkService from the environment.
    @EnvironmentObject var deepLinkService: DeepLinkService

    // 2. State properties to control the alert.
    @State private var showAlert = false
    @State private var alertTitle = ""
    @State private var alertMessage = ""

    var body: some View {
        VStack(spacing: 20) {
            Text("Universal Link Test")
                .font(.largeTitle)

            // 3. A button to simulate sharing a profile link ("pull" model).
            Button("Simulate Profile Link") {
                let url = URL(string: "https://www.strike-force.app/profile?userID=12345")!
                deepLinkService.handleDeepLink(url)
            }

            // 4. A button to simulate sharing an invite link ("push" model).
            Button("Simulate Invite Link") {
                let url = URL(string: "https://www.strike-force.app/invite?token=abcde")!
                deepLinkService.handleDeepLink(url)
            }
        }
        // 5. Listen for the .deepLinkReady notification.
        .onReceive(NotificationCenter.default.publisher(for: .deepLinkReady)) { _ in
            // 6. When the notification is received, get the pending deep link.
            guard let deepLink = deepLinkService.getPendingDeepLink() else { return }

            // 7. Configure the alert based on the type of deep link.
            switch deepLink {
            case .profile(let userID):
                alertTitle = "Profile Link Received"
                alertMessage = "User ID: \(userID)"
            case .invite(let token):
                alertTitle = "Invite Link Received"
                alertMessage = "Token: \(token)"
            }
            
            // 8. Show the alert.
            showAlert = true
        }
        // 9. The alert that will be displayed.
        .alert(isPresented: $showAlert) {
            Alert(title: Text(alertTitle), message: Text(alertMessage), dismissButton: .default(Text("OK")))
        }
    }
}
