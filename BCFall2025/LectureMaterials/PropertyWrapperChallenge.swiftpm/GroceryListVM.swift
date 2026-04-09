
import Foundation

class GroceryListVM: ObservableObject {
    @Published var items: [GroceryItem]
    @Published var count: Int
    func addItem(itemName: String, price: Double) {
        items.append(GroceryItem(name: itemName, cost: price, quantity: 1))
    }
    
    func increment(itemName: String) {
        
    }
    
    func decrementQuantity(itemName: String) {
        if let index = items.firstIndex(where: { $0.name == itemName }) {
            let oldItem = items[index]
            let newQuantity = max(0, oldItem.quantity - 1)
            let newItem = GroceryItem(
                name: oldItem.name,
                quantity: newQuantity,
                cost: oldItem.unitCost
            )
            // Remove and re-add
            items.remove(at: index)
            items.insert(newItem, at: index)
        } else {
            print("Error: item not found")
        }
    }
    
    init(items: [GroceryItem] = []) {
        self.items = items
    }
}






























//class ViewModel: ObservableObject {
//    @Published var items: [GroceryItem] = []
//    
//    init(items: [GroceryItem]) {
//        self.items = items
//    }
//    
//    func addItem(itemName: String, unitPrice: Double) {
//        let item = GroceryItem(name: itemName, quantity: 1, unitCost: unitPrice)
//        items.append(item)
//    }
//    
//    func incrementQuantity(itemName: String) {
//        if let index = items.firstIndex(where: { $0.name == itemName }) {
//            let oldItem = items[index]
//            let newItem = GroceryItem(
//                name: oldItem.name,
//                quantity: oldItem.quantity + 1,
//                unitCost: oldItem.unitCost
//            )
//            // Remove and re-add
//            items.remove(at: index)
//            items.insert(newItem, at: index)
//        } else {
//            print("Error: item not found")
//        }
//    }
//    
//    func decrementQuantity(itemName: String) {
//        if let index = items.firstIndex(where: { $0.name == itemName }) {
//            let oldItem = items[index]
//            let newQuantity = max(0, oldItem.quantity - 1)
//            let newItem = GroceryItem(
//                name: oldItem.name,
//                quantity: newQuantity,
//                unitCost: oldItem.unitCost
//            )
//            // Remove and re-add
//            items.remove(at: index)
//            items.insert(newItem, at: index)
//        } else {
//            print("Error: item not found")
//        }
//    }
//}































////
////  File.swift
////  PropertyWrapperChallenge
////
////  Created by Alec Hance on 8/25/25.
////
//
//import Foundation
//
//class GroceryListVM: ObservableObject {
//    @Published var items: [GroceryItem]
//    
//    init() {
//        self.items = []
//    }
//    
//    func addItem(itemName: String, unitPrice: Double) -> Void {
//        let item = GroceryItem(name: itemName, unitCost: unitPrice)
//        items.append(item)
//    }
//    
//    func incrementQuantity(itemName: String) {
//        if let index = items.firstIndex(where: {
//                    $0.name.lowercased() == itemName.lowercased()
//        }) {
//            items[index].quantity += 1
//        }
//    }
//    
//    func decrementQuantity(itemName: String) {
//        if let index = items.firstIndex(where: {
//                    $0.name.lowercased() == itemName.lowercased()
//        }) {
//            items[index].quantity -= 1
//        }
//    }
//    
//}
