//
//  GroceryItem.swift
//  observableProjectChallenge
//
//  Created by Alec Hance on 9/3/25.
//

import Foundation

//struct GroceryItem: Identifiable, Equatable {
//    var id: UUID = UUID()
//    var name: String
//    var quantity: Int
//    var unitCost: Double
//    
//}

@Observable class GroceryItem: Identifiable {
    var id: UUID = UUID()
    var name: String
    var quantity: Int
    var unitCost: Double
    
    init(name: String, quantity: Int, unitCost: Double) {
        self.name = name
        self.quantity = quantity
        self.unitCost = unitCost
    }
}
