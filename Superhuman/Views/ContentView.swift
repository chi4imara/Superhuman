import SwiftUI

struct ContentView: View {
    @State private var selection: Tab = .superheroes
    
    enum Tab {
        case superheroes
        case supervillains
    }
    
    var body: some View {
        TabView(selection: $selection) {
            SuperhumanListView(categories: "Superheroes")
                .tabItem {
                    Image("superheroes")
                        .renderingMode(.template)
                    Text("Superheroes")
                }
                .tag(Tab.superheroes)
            
            SuperhumanListView(categories: "Supervillains")
                .tabItem {
                    Image("supervillains")
                        .renderingMode(.template)
                    Text("Supervillains")
                }
                .tag(Tab.supervillains)
        }
        .tint(.white)
        .onAppear {
            IconMode()
        }
    }
}

#Preview {
    ContentView()
        .environment(ModelData())
}
