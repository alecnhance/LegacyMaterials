import SwiftUI

//struct Fruit: Hashable {
//    var name: String
//    var funFact: String
//}
//
//struct ContentView: View {
//    var body: some View {
//        NavigationStack {
//            VStack {
//                Text("Content View").font(.title)
//                NavigationLink(value: "List View") {
//                    Text("Go to listView")
//                }
//            }.navigationDestination(for: String.self, destination:{ astr in
//                switch astr {
//                case "List View": ListView()
//                default: ContentView()
//                }
//            })
//            .navigationDestination(for: Fruit.self, destination:{ fruit in
//                DetailView(fruit: fruit)
//            })
//        }
//    }
//}
//
//struct ListView: View {
//    var fruits: [Fruit] = [Fruit(name: "Banana", funFact: "bananas prevent cramping"), Fruit(name: "Kiwi", funFact: "This is also a bird name")]
//    var body: some View {
//        VStack {
//            Text("List View").font(.title)
//            ForEach(fruits, id: \.self.name) { fruit in
//                NavigationLink(value: fruit) {
//                    Text("Go to \(fruit.name) page")
//                }
//            }
//        }
//    }
//}
//
//struct DetailView: View {
//    var fruit: Fruit
//    var body: some View {
//        VStack {
//            Text(fruit.name).font(.title).padding(.vertical, 10)
//            Text(fruit.funFact)
//            NavigationLink(value: "Content View") {
//                Text("Go to content view")
//            }
//        }
//    }
//}





















struct Fruit: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let fact: String
}

enum Step: Hashable {
    case listView
    case fruit(Fruit)
}

struct ContentView: View {
    @State private var path: [Step] = [] // The navigation path

    var body: some View {
        NavigationStack(path: $path) {
            VStack(spacing: 20) {
                Text("Content View").font(.largeTitle)
                
                NavigationLink(value: Step.listView) {
                    Text("Go to List View").font(.title)
                }
            }
            .navigationDestination(for: Step.self) { step in
                switch (step) {
                case .fruit(let fruit):
                    DetailView(fruit: fruit, path: $path)
                case .listView:
                    ListView(path: $path)
                }
                
            }
        }
    }
}

struct ListView: View {
    let fruits = [
        Fruit(name: "Apple", fact: "Apples float in water."),
        Fruit(name: "Banana", fact: "Bananas are berries."),
        Fruit(name: "Cherry", fact: "Cherries are related to plums.")
    ]
    
    @Binding var path: [Step]

    var body: some View {
        VStack(spacing: 20) {
            Text("List View").font(.largeTitle)
            
            ForEach(fruits) { fruit in
                NavigationLink(value: Step.fruit(fruit)) {
                    Text("Go to \(fruit.name) detail page").font(.title)
                }
            }
        }
    }
}

struct DetailView: View {
    var fruit: Fruit
    @Binding var path: [Step]

    var body: some View {
        VStack(spacing: 20) {
            Text(fruit.name).font(.largeTitle)
            Text(fruit.fact)
            
            Button("Back to Content View") {
                path.removeAll()
            }
            .padding()
        }
    }
}
