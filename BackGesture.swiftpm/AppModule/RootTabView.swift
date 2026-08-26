import SwiftUI

struct RootTabView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house")
                }

            SetupGuideView()
                .tabItem {
                    Label("Setup", systemImage: "hand.draw")
                }

            BrowserView()
                .tabItem {
                    Label("Try It", systemImage: "safari")
                }

            AboutView()
                .tabItem {
                    Label("About", systemImage: "info.circle")
                }
        }
    }
}
