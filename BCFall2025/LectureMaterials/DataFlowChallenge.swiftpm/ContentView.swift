import SwiftUI

struct ContentView: View {
    @State var values: [String] = ["Strawberry", "Oatmeal", "Ginger", "Beef", "Bread"]
    @State var newItem: String = ""
    var body: some View {
        VStack {
            Spacer()
//            Text("Grocery List").font(.title)
            OwnView(text: "Grocery List")
            ForEach(values, id: \.self) { val in
                Text(val).foregroundStyle(.red).padding(.vertical, 10)
            }
            Button("Click here to remove the last grocery item") {
                values.removeLast()
            }
            Spacer()
//            Text("Add to List").font(.title)
            OwnView(text: "Add to List")
            otherView
            Spacer()
        }
    }
    
    private var otherView: some View {
        VStack {
            TextField("Enter item", text: $newItem).multilineTextAlignment(.center)
            Button("Click here to add item") {
                values.append(newItem)
                newItem = ""
            }
        }
    }
}

struct OwnView: View {
    var text: String
    var body: some View {
        Text(text).font(.title)
    }
}

