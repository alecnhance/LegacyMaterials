//
//  ContentView.swift
//  Week8Day2
//
//  Created by Shreya Malpani on 3/12/24.
//

import SwiftUI

// Demonstration to highlight the difference between ObservedObject and StateObject

class CounterViewModel: ObservableObject {
    var counter = 0
    
    func increment() {
        counter += 1
        print("Ran")
    }
}

struct ThirdView: View {
    @EnvironmentObject var viewModel: CounterViewModel
    //@ObservedObject var viewModel: CounterViewModel
    var body: some View {
        VStack {
            Text("ThirdView Counter: \(viewModel.counter)")
        }
    }
}

struct CounterView: View {
    // initialize viewModel with the @ObservedObject property wrapper to show how counter resets to 0 when a random number is generated
    // this is because randomNumber is an @State var so any change in the value of randomNumber triggers a redraw, which causes viewModel to be destroyed and reinstantiated
    // to maintain a consistent viewModel that does not get destroyed and reinstantiated upon UI redraw, we use @StateObject
    // change @ObservedObject to @StateObject and show the difference
    @StateObject var viewModel = CounterViewModel()
    
    var body: some View {
        VStack {
            Text("Counter: \(viewModel.counter)")
            Button("Increment") {
                viewModel.increment()
            }
            ThirdView()
            //ThirdView(viewModel: viewModel)
        }.environmentObject(viewModel)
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
