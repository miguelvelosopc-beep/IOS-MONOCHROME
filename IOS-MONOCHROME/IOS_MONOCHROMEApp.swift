import SwiftUI

@main
struct IOS_MONOCHROMEApp: App {
    var body: some Scene {
        WindowGroup {
            HomeView()
                .preferredColorScheme(.dark)
        }
    }
}
