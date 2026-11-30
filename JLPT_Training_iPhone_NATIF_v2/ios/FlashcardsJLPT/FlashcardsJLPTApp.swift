import SwiftUI

@main struct FlashcardsJLPTApp:App {
    @StateObject private var store=JLPTStore()
    var body:some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store)
                .tint(Color(red:0.72,green:0.16,blue:0.22))
                .preferredColorScheme(.light)
        }
    }
}
