import SwiftUI

struct Fruit: Identifiable, Hashable {
    var id: UUID = UUID()
    var name: String
    var fact: String
}

let fruits = [Fruit(name: "Apple", fact: "Apple Fact"), Fruit(name: "Banana", fact:"banana fact"), Fruit(name: "Pear", fact: "Pear Fact")]

struct ContentView: View {
    var body: some View {
        NavigationStack {
            VStack {
                Text("Content View").font(.largeTitle).bold()
                NavigationLink("got to list view", value: 3)
            }
            .navigationDestination(for: Int.self) { val in
                ListView()
            }
            .navigationDestination(for: Fruit.self) { val in
                FruitView(fruit: val)
            }
            .navigationDestination(for: String.self) { val in
                ContentView()
            }
        }
    }
}

struct ListView: View {
    var body: some View {
        VStack {
            Text("List View").font(.largeTitle)
            ForEach(fruits, id: \.id) { val in
                NavigationLink(value: val) {
                    Text("Go to \(val.name) detail page")
                }
            }
        }
    }
}

struct FruitView: View {
    var fruit: Fruit
    var body: some View {
        VStack {
            Text("\(fruit.name)").font(.largeTitle)
            Text("\(fruit.fact)")
            NavigationLink(value: "hello") {
                Text("Go to content view")
            }
        }
    }
}

