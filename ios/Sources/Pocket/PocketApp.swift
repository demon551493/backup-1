import SwiftUI

@main
struct PocketApp: App {
    @StateObject private var store = WalletStore()

    var body: some Scene {
        WindowGroup {
            MainView()
                .environmentObject(store)
        }
    }
}
