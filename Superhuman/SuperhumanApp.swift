import SwiftUI

@main
struct SuperhumanApp: App {
    @State private var modelData = ModelData()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(modelData)
                .environment(\.managedObjectContext, PersistenceController.shared.container.viewContext)
        }
    }
}
