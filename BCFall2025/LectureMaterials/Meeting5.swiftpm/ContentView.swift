import SwiftUI

//struct ContentView: View {
//    @State var alist: [String] = ["Strawberry", "Oatmeal", "Ginger", "Beef", "Bread"]
//    var body: some View {
//        VStack {
//            Text("Grocery List").font(.title)
//            ForEach(alist, id: \.self) { item in
//                Text(item).foregroundStyle(.red)
//            }
//            Button("Click here to remove last grocery item") {
//                alist.removeLast()
//            }.foregroundStyle(.red)
//        }
//    }
//}


struct ContentView: View {
    @State var alist: [String] = ["Strawberry", "Oatmeal", "Ginger", "Beef", "Bread"]
    @State var input: String = ""
    var body: some View {
        VStack {
            Spacer()
            Text("Grocery List").font(.title)
            ForEach(alist, id: \.self) { item in
                Text(item).foregroundStyle(.red)
            }
            Button("Click here to remove last grocery item") {
                alist.removeLast()
            }.foregroundStyle(.red)
            Spacer()
            Text("Add to List").font(.title)
            TextField("Input new item", text: $input).multilineTextAlignment(.center)
            Button("Click here to add new item") {
                alist.append(input)
                input = ""
            }.foregroundStyle(.red)
            Spacer()
        }
    }
}
