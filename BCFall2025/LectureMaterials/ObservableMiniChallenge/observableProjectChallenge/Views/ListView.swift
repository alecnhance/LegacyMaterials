//
//  ListView.swift
//  observableProjectChallenge
//
//  Created by Alec Hance on 9/3/25.
//

import SwiftUI

struct ListView: View {
    var viewModel: ViewModel
    @State var inputName: String = ""
    @State var inputCost: String = ""
    var body: some View {
        VStack {
            Text("Grocery List").font(.title).frame(maxWidth: .infinity, alignment: .leading)
            ForEach(viewModel.items) { item in
                HStack {
                    Text(item.name)
                    Text(String(format: "%.2f", item.unitCost))
                    Spacer()
                    Button {
                        viewModel.decrementQuantity(itemName: item.name)
                    } label: {
                        Image(systemName: "minus.circle.fill")
                    }
                    Text(item.quantity.description)
                    Button {
                        viewModel.incrementQuantity(itemName: item.name)
                    } label: {
                        Image(systemName: "plus.circle.fill")
                        
                    }
                }
            }
            Spacer()
            HStack {
                TextField("Item Name", text: $inputName).multilineTextAlignment(.center)
                TextField("Cost", text: $inputCost).multilineTextAlignment(.center)
            }
            Button("Add Item") {
                viewModel.addItem(itemName: inputName, unitPrice: Double(inputCost) ?? 0)
                inputName = ""
                inputCost = ""
            }.foregroundStyle(.white).padding(5).background(
                RoundedRectangle(cornerRadius: 10)
                    .fill(.blue)
            )
        }.padding()
    }
}

//#Preview {
//    ListView()
//}
