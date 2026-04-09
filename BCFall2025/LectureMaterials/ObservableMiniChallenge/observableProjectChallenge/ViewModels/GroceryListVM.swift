//
//  GroceryListVM.swift
//  observableProjectChallenge
//
//  Created by Alec Hance on 9/3/25.
//

import Foundation

@Observable class ViewModel {
    var items: [GroceryItem] = []
    
    init(items: [GroceryItem]) {
        self.items = items
    }
    
    func addItem(itemName: String, unitPrice: Double) {
        let item: GroceryItem = GroceryItem(name: itemName, quantity: 1, unitCost: unitPrice)
        items.append(item)
    }
    
    func incrementQuantity(itemName: String) {
        if let unwrappedIndex = items.firstIndex(where: {
            $0.name == itemName
        }) {
            items[unwrappedIndex].quantity = items[unwrappedIndex].quantity + 1
        } else {
            print("Error")
        }
    }
    
    func decrementQuantity(itemName: String) {
        if let unwrappedIndex = items.firstIndex(where: {
            $0.name == itemName
        }) {
            items[unwrappedIndex].quantity = items[unwrappedIndex].quantity - 1
        } else {
            print("Error")
        }
    }
}
