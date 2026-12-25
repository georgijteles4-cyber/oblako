import SwiftUI

@main struct OblakoApp: App {
    var body: some Scene { WindowGroup { RootView() } }
}

let palette: [Color] = [.blue, .indigo, .purple, .teal, .green, .pink]

struct RootView: View {
    @AppStorage("accent") var accent = 0
    var body: some View {
        TabView {
            ProfileView().tabItem { Label("Профиль", systemImage: "person.circle") }
            SettingsView().tabItem { Label("Настройки", systemImage: "cloud") }
        }
        .tint(palette[accent])
        .fontDesign(.serif)
        .overlay(alignment: .bottom) { Mascots().padding(.bottom, 45) }
    }
}
