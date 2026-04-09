import SwiftUI
//
//
//

struct ContentView: View {
    @State var num1: Int = 0
    @State var num2: Int = 0
    @State var num3: Int = 0
    var body: some View {
        VStack {
            Text("number one: \(num1)")
            Text("number one: \(num2)")
            Text("number one: \(num3)")
            CustomButton(number: $num1)
            CustomButton(number: $num2)
            CustomButton(number: $num3)
            Button("clear") {
                num1 = 0
                num2 = 0
                num3 = 0
            }
        }
    }
}

struct CustomButton: View {
    @Binding var number: Int
    var body: some View {
        HStack {
            Button {
                number += 1
            } label: {
                Image(systemName: "plus.circle.fill")
            }
            Text("\(number)")
            Button {
                number -= 1
            } label: {
                Image(systemName: "minus.circle.fill")
            }
        }
    }
}


//
//
//
//
//
//
//
//
//
//


//
//
//
//
//
//
//
//
//
//
//
//struct ContentView: View {
//    @State var num1: Int = 0
//    @State var num2: Int = 10
//    @State var num3: Int = 13
//    var body: some View {
//        VStack(spacing: 10) {
//            Text("\(num1)")
//            Text("\(num2)")
//            Text("\(num3)")
//            CustomButton(number: $num1)
//            CustomButton(number: $num2)
//            CustomButton(number: $num3)
//            Button("reset") {
//                num1 = 0
//                num2 = 0
//                num3 = 0
//            }
//        }
//    }
//}
//
//struct CustomButton: View {
//    @Binding var number: Int
//    var body: some View {
//        HStack(spacing: 15) {
//            Button {
//                number += 1
//            } label: {
//                Image(systemName: "plus").foregroundStyle(.purple)
//            }
//            Text("\(number)")
//            Button {
//                number -= 1
//            } label: {
//                Image(systemName: "minus").foregroundStyle(.purple)
//            }
//                
//        }.background(
//            RoundedRectangle(cornerRadius: 10).stroke(.gray)
//        )
//    }
//}
