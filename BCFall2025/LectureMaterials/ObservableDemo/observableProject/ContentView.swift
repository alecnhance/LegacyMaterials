//
//  ContentView.swift
//  observableProject
//
//  Created by Alec Hance on 9/3/25.
//

import SwiftUI

@Observable class CounterViewModel {
    var counter = 0
    
    func increment() {
        counter += 1
        print("Ran")
    }
}

struct ThirdView: View {
    @Environment(CounterViewModel.self) var viewmodel: CounterViewModel
    //@ObservedObject var viewModel: CounterViewModel
    var body: some View {
        VStack {
            Text("ThirdView Counter: \(viewmodel.counter)")
        }
    }
}

struct CounterView: View {
    // initialize viewModel with the @ObservedObject property wrapper to show how counter resets to 0 when a random number is generated
    // this is because randomNumber is an @State var so any change in the value of randomNumber triggers a redraw, which causes viewModel to be destroyed and reinstantiated
    // to maintain a consistent viewModel that does not get destroyed and reinstantiated upon UI redraw, we use @StateObject
    // change @ObservedObject to @StateObject and show the difference
    @State var viewModel = CounterViewModel()
    
    var body: some View {
        VStack {
            Text("Counter: \(viewModel.counter)")
            Button("Increment") {
                viewModel.increment()
            }
            ThirdView()
            //ThirdView(viewModel: viewModel)
        }.environment(viewModel)
    }
}

struct ContentView: View {
    @State var randomNumber = 0
    
    var body: some View {
        VStack {
            Text("Random number: \(randomNumber)")
            Button("Generate") {
                randomNumber = (0...100).randomElement() ?? 0
            }
            CounterView()
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
