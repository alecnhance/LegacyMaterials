import SwiftUI

struct ContentView: View {
    @State var myInput = "Initial"
    var body: some View {
        VStack {
            TextField("Enter Text", text: $myInput)
                .multilineTextAlignment(.center)
            //MySubview(value: myInput)
            MySubview(value: $myInput)
        }
    }
}

struct MySubview: View {
    //var value: String
    //@State var value: String
    @Binding var value: String
    var body: some View {
        VStack {
            Text("You entered: " + value)
            Button("Remove last letter", action: {
                value.popLast()
            })
        }
    }
}

//struct PreviewWrapper: View {
//    var text: String = "Hello"
//    //@State var text: String = "HEllo"
//    var body: some View {
//        MySubview(value: text)
//        //MySubview(value: $text)
//    }
//}
//#Preview {
//    PreviewWrapper()
//}

