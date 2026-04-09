//
//  MainView.swift
//  observableProjectChallenge
//
//  Created by Alec Hance on 9/3/25.
//

import SwiftUI

struct MainView: View {
    @State var viewModel = ViewModel(items: [])
    var body: some View {
        NavigationStack {
            VStack {
                testView
                NavigationLink("Navigate", destination: ListView(viewModel: viewModel))
            }
        }
    }
    
    var testView: some View {
        VStack {
            Text("Testing the List")
            ForEach(viewModel.items) { item in
                Text(String(format: "%@, %d", item.name, item.quantity))
            }
        }
    }
}

#Preview {
    MainView()
}
