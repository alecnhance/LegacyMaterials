import SwiftUI

struct ContentView: View {
    @State var name: String = ""
    @State var cost: String = ""
    @StateObject var vm: GroceryListVM = GroceryListVM()
    var body: some View {
        VStack {
            Text("Grocery List").font(.largeTitle).bold()
            ForEach(vm.items, id: \.id) { item in
                HStack {
                    Text("\(item.name)")
                    Text("\(item.cost)")
                    Button {
                        
                    } label: {
                        Image(systemName: "plus.circle.fill")
                    }
                    Text("\(item.quantity)")
                    Button {
                        
                    } label: {
                        Image(systemName: "minus.circle.fill")
                    }
                }
            }
            Spacer()
            HStack {
                TextField("item name", text: $name).multilineTextAlignment(.center)
                TextField("item cost", text: $cost).multilineTextAlignment(.center)
            }
            Button {
                vm.addItem(itemName: name, price: Double(cost) ?? 0.0)
                name = ""
                cost = ""
            } label: {
                Text("Add")
            }
        }
    }
}




























//struct ContentView: View {
//    @StateObject var viewModel: ViewModel = ViewModel(items: [GroceryItem(name: "Food", quantity: 1, unitCost: 10.50)])
//    @State var inputName: String = ""
//    @State var inputCost: String = ""
//    var body: some View {
//        VStack {
//            Text("Grocery List").font(.title).frame(maxWidth: .infinity, alignment: .leading).padding(.bottom, 10)
//            ForEach(viewModel.items) { item in
//                HStack {
//                    Text("\(item.name)").bold()
//                    Text(String(format: "%.2f", item.unitCost)).foregroundStyle(.gray)
//                    Spacer()
//                    Button {
//                        viewModel.incrementQuantity(itemName: item.name)
//                    } label: {
//                        Image(systemName: "plus.circle.fill")
//                    }
//                    Text("\(item.quantity)")
//                    Button {
//                        viewModel.decrementQuantity(itemName: item.name)
//                    } label: {
//                        Image(systemName: "minus.circle.fill")
//                    }
//                }
//            }
//            Spacer()
//            HStack {
//                TextField("Item Name", text: $inputName).multilineTextAlignment(.center)
//                TextField("Item Cost", text: $inputCost).multilineTextAlignment(.center)
//            }
//            Button("Submit") {
//                viewModel.addItem(itemName: inputName, unitPrice: Double(inputCost) ?? 0)
//                inputName = ""
//                inputCost = ""
//            }.foregroundStyle(.white).padding(10).background(RoundedRectangle(cornerRadius: 10))
//        }.frame(maxWidth: .infinity, alignment: .leading).padding()
//    }
//}






























//struct ContentView: View {
//    @StateObject var viewModel = ViewModel(items: [])
//    var body: some View {
//        VStack {
//            ListView(viewModel: viewModel)
//        }
//    }
//    
//    var testView: some View {
//        VStack {
//            Text("Testing the List")
//            ForEach(viewModel.items) { item in
//                Text(String(format: "%@, %d", item.name, item.quantity))
//            }
//        }
//    }
//}
//
//struct ListView: View {
//    @ObservedObject var viewModel: ViewModel
//    @State var inputName: String = ""
//    @State var inputCost: String = ""
//    var body: some View {
//        VStack {
//            Text("Grocery List").font(.title).frame(maxWidth: .infinity, alignment: .leading)
//            ForEach(viewModel.items) { item in
//                HStack {
//                    Text(item.name)
//                    Text(String(format: "%.2f", item.unitCost))
//                    Spacer()
//                    Button {
//                        viewModel.decrementQuantity(itemName: item.name)
//                    } label: {
//                        Image(systemName: "minus.circle.fill")
//                    }
//                    Text(item.quantity.description)
//                    Button {
//                        viewModel.incrementQuantity(itemName: item.name)
//                    } label: {
//                        Image(systemName: "plus.circle.fill")
//                        
//                    }
//                }
//            }
//            Spacer()
//            HStack {
//                TextField("Item Name", text: $inputName).multilineTextAlignment(.center)
//                TextField("Cost", text: $inputCost).multilineTextAlignment(.center)
//            }
//            Button("Add Item") {
//                viewModel.addItem(itemName: inputName, unitPrice: Double(inputCost) ?? 0)
//                inputName = ""
//                inputCost = ""
//            }.foregroundStyle(.white).padding(5).background(
//                RoundedRectangle(cornerRadius: 10)
//                    .fill(.blue)
//            )
//        }.padding()
//    }
//}
//
//
