import SwiftUI

@main
struct SNOWMessengerApp: App {
    @StateObject private var session = AppSession()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(session)
                .preferredColorScheme(.dark)
        }
    }
}

@MainActor
final class AppSession: ObservableObject {
    @Published var isAuthenticated = false
    @Published var phoneNumber = ""
}
