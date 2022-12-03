import SwiftUI

@main
struct First_swift_projectApp: App {
    //Required to use observable objects when simulating the app
    @StateObject private var modelData = ModelData()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
            //Required to use observable objects when simulating the app
                .environmentObject(modelData)
        }
    }
}
