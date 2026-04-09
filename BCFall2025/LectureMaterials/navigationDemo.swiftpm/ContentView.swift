import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            Text("First Tab")
                .tabItem {
                    Label("Home", systemImage: "house")
                }

            CustomView()
                .tabItem {
                    Label("Settings", systemImage: "gear")
                }
        }
    }
}
//
struct CustomView: View {
    var body: some View {
        VStack {
            Text("Custom View")
            Button("Button") {
                
            }
            Image(systemName: "person")
        }
    }
}


 //First Demo

//struct ContentView: View {
//    var body: some View {
//        NavigationStack {
//            VStack {
//                NavigationLink("link to View 1", destination: View1())
//                NavigationLink("link to View 2", destination: View2())
//                NavigationLink("link to View 3", destination: View3())
//            }
//        }
//    }
//}



struct View1: View {
    var body: some View {
        Text("View 1")
        NavigationLink("link to View 2", destination: View2())
        
    }
}

struct View2: View {
    var body: some View {
        Text("View 2")
    }
}

struct View3: View {
    var body: some View {
        VStack {
            Text("View 3")
            
        }.navigationBarBackButtonHidden(true)
    }
}


//struct ContentView: View {
//    var body: some View {
//        NavigationStack {
//            VStack {
//                NavigationLink(destination: View1()) {
//                    Text("Link to View 1")
//                }
//                NavigationLink(destination: View2()) {
//                    Text("Link to View 2")
//                }
//                NavigationLink(destination: View3()) {
//                    Text("Link to View 3")
//                }
//            }
//        }
//    }
//}

