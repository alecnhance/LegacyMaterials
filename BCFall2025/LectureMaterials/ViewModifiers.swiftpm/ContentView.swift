import SwiftUI

//struct ContentView: View {
//    let myRoutine: [String] = ["Wake up", "Brush Teeth", "Shower", "Breakfast", "Go to class"]
//
//    let myClasses: [String] = ["CS1331", "ECON2110", "CS2110"]
//    var body: some View {
//        VStack {
//            Spacer()
//            Text("My Routine")
//            VStack {
//                ForEach(myRoutine, id: \.self) { text in
//                    Text(text)
//                }
//            }
//            Spacer()
//            Text("Today's Classes")
//            HStack {
//                ForEach(myClasses, id: \.self) { text in
//                    Text(text)
//                }
//            }
//            Spacer()
//            Button {
//                print("Hi")
//            } label: {
//                Text("Click me to print \"Hi\"")
//            }
//            Spacer()
//        }
//    }
//}

struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "cloud.sun")
            Label("Is it sunny today", systemImage: "question")
            HStack {
                Button {
                    print("Yep")
                } label: {
                    HStack {
                        Text("Yep")
                        Image(systemName: "face.smiling")
                    }
                }
                Button {
                    print("Nope")
                } label: {
                    HStack {
                        Text("Nope")
                        Image(systemName: "face.smiling")
                    }
                }
            }
        }
    }
}

//struct ContentView: View {
//    let myRoutine: [String] = ["Wake up", "Brush Teeth", "Shower", "Breakfast", "Go to class"]
//
//    let myClasses: [String] = ["CS1331", "ECON2110", "CS2110"]
//    var body: some View {
//        VStack {
//            Spacer()
//            Text("My Routine").font(.title).padding(.bottom, 10).foregroundStyle(.white).background(.gray)
//            VStack(alignment: .leading) {
//                ForEach(myRoutine, id: \.self) { text in
//                    Text(text).foregroundStyle(.white)
//                }
//            }
//            Spacer()
//            Text("Today's Classes").foregroundStyle(.white)
//            HStack {
//                ForEach(myClasses, id: \.self) { text in
//                    Text(text).foregroundStyle(.white).padding(.trailing, 30)
//                        .background(.gray)
//                }
//            }.padding(10).background(.red)
//            Spacer()
//            Button {
//                print("Hi")
//            } label: {
//                Text("Click me to print \"Hi\"").frame(width: UIScreen.main.bounds.width, alignment: .leading)
//            }
//            Spacer()
//        }.frame(maxWidth: .infinity).background(.black)
//    }
//}


