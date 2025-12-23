import SwiftUI

@main
struct lab5App: App {
    @StateObject var appSettings = AppSettings()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(appSettings) 
        }
    }
}
