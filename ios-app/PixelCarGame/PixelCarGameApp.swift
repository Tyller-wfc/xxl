import SwiftUI

@main
struct PixelCarGameApp: App {
    var body: some Scene {
        WindowGroup {
            WebGameView()
                .ignoresSafeArea()
                .statusBarHidden(false)
        }
    }
}
