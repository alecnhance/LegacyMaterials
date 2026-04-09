import SwiftUI

//struct ContentView: View {
//    var body: some View {
//        VStack {
//            Text("Atlanta").font(.system(size: 35)).padding(.top, 50)
//            Text("81*").font(.system(size: 85))
//            HStack {
//                ForEach((0...7), id: \.self) { num in
//                    VStack {
//                        Text("7:30")
//                        Image(systemName: "sun.max")
//                        Text("80*")
//                    }
//                }
//            }.padding(.top, 50)
//            VStack {
//                ForEach((0...10), id: \.self) { num in
//                    HStack(spacing: 20) {
//                        Text("Wed")
//                        Image(systemName: "sun.min")
//                        Text("65")
//                        Rectangle()
//                            .fill(.orange)
//                            .frame(width: UIScreen.main.bounds.width * 0.4, height: 5)
//                        Text("80")
//                    }
//                }
//            }.padding(.top, 30)
//            
//            Spacer()
//        }.frame(maxWidth: .infinity).background(.blue)
//    }
//}

//struct ContentView: View {
//    var routine: [String] = ["ONe","TWo", "Otheradsfasd"]
//    var classes: [String] = ["class1", "class 2", "class 3"]
//    var body: some View {
//        VStack {
//            Spacer()
//            Spacer()
//            VStack {
//                Text("My Routine")
//                    .foregroundStyle(Color.white)
//                    .padding(.bottom, 10)
//                    .frame(width: UIScreen.main.bounds.width * 0.5)
//                    .background(.gray)
//                    .font(.system(size: 35))
//                VStack(alignment: .leading) {
//                    ForEach(routine, id: \.self) { name in
//                        Text(name).foregroundStyle(Color.white)
//                    }
//                }
//            }
//            Spacer()
//            Text("Today's Classes").foregroundStyle(Color.white)
//            HStack {
//                ForEach(classes, id: \.self) { num in
//                    Text(num).foregroundStyle(Color.white).background(.gray)
//                }
//            }.padding().background(.red)
//            Spacer()
//            HStack {
//                Button {
//                    print("Hi")
//                } label: {
//                    Text("Click me to print Hi")
//                }
//                Spacer()
//            }
//            Spacer()
//        }.frame(maxWidth: .infinity).background(.black)
//    }
//}

//struct ContentView: View {
//    var body: some View {
//        ZStack {
//            RoundedRectangle(cornerRadius: 20).fill(Color.yellow)
//            VStack {
//                Text("Bootcamp is Awesome")
//                Text("Above Text is Correct")
//                Image(systemName: "star.fill")
//                HStack {
//                    Button("TextLabel") {
//                        print("Clicked")
//                    }
//                    Button {
//                        print("Clicked 2")
//                    } label: {
//                        Image(systemName: "person.circle")
//                    }
//                }
//            }
//        }
//    }
//}


struct Class: Identifiable {
    var id: UUID = UUID()
    var name: String
    var capacity: Int
    var subject: String
    var imageString: String
}

struct ContentView: View {
    let routineList: [String] = ["item1","item2", "item3"]
//    let classList: [String] = ["Name1", "Name2", "Class3"]
    let classList: [Class] = [Class(name: "1301", capacity: 100, subject: "CS", imageString: "sun.max"), Class(name: "4400", capacity: 20, subject: "Databases", imageString: "person.circle")]
    var body: some View {
        VStack {
            Spacer()
            Text("My Routine")
            Spacer()
            VStack {
                ForEach(routineList, id: \.self) { name in
                    Text("\(name)")
                }
            }
            Spacer()
            Text("Classes")
            HStack {
                ForEach(classList, id: \.id) { className in
                    VStack {
                        Text("\(className.name)")
                        Text("\(className.capacity)")
                        Image(systemName: "\(className.imageString)")
                    }
                }
            }
            Spacer()
            Button("Click me to Print Hi") {
                print("Hi")
            }
            Spacer()
        }
    }
}

//struct ContentView: View {
//    var body: some View {
//        VStack {
//            Image(systemName: "cloud.sun")
//            Label("Is it sunny today", image: "sun.max")
//            HStack {
//                Button {
//                    print("Nope")
//                } label: {
//                    HStack {
//                        Text("Nope")
//                        Image(systemName: "hand.thumbsdown")
//                    }
//                }
//                Button {
//                    print("Yep")
//                } label: {
//                    HStack {
//                        Text("Yep")
//                        Image(systemName: "face.smiling")
//                    }
//                }
//            }
//        }
//    }
//}

//struct ContentView: View {
//    let extraList: [String] = [asdfkl;asjd]
//    var body: some View {
//        ZStack {
//            RoundedRectangle(cornerRadius: 20.0).fill(Color.yellow)
//            VStack {
//                Text("Bootcamp is Awesome")
//                Text("The above text is correct")
//                Image(systemName: "star.fill")
//                HStack {
//                    Button {
//                        print("Clicked")
//                    } label: {
//                        Text("Button Label")
//                    }
//                    Button("Text Label") {
//                        print("clicked")
//                    }
//                }
//            }
//        }
//    }
//}

//struct ContentView: View {
//    var body: some View {
//        ZStack {
//            RoundedRectangle(cornerRadius: 20.0).fill(Color.yellow)
//            VStack {
//                Text("Bootcamp is Awesome")
//                Text("The above text is correct")
//                Image(systemName: "star.fill")
//                HStack {
//                    Button {
//                        print("Clicked")
//                    } label: {
//                        Text("Button Label")
//                    }
//                    Button("Text Label") {
//                        print("clicked")
//                    }
//                }
//            }
//        }
//    }
//}

//struct ContentView: View {
//    var routine: [String] = ["ONe","TWo", "Longer"]
//    var classes: [String] = ["class1", "class 2"]
//    var body: some View {
//        VStack {
//            Text("City")
//                .font(.system(size: 40))
//                .padding(.top, 40)
//            Text("79*").font(.system(size: 70)).padding(.top, 20)
//            HStack {
//                ForEach((0...5), id: \.self) { num in
//                    VStack {
//                        Text("Time")
//                        Image(systemName: "sun.max")
//                        Text("Temp")
//                    }
//                }
//            }.padding(.bottom, 30)
//            VStack {
//                ForEach((0...10), id: \.self) { num in
//                    HStack {
//                        Text("Today")
//                        Image(systemName: "sun.min")
//                        Text("Temp1")
//                        Rectangle().frame(width: UIScreen.main.bounds.width * 0.15, height: 2)
//                        Text("High Temp")
//                    }
//                }
//            }
//            Spacer()
//        }.frame(maxWidth: .infinity).background(.blue)
//    }
//}























// Demo Answer Key
//struct ContentView: View {
//    var body: some View {
//        ZStack {
//            RoundedRectangle(cornerRadius: 20).fill(.yellow)
//            VStack {
//                Text("Bootcamp is Awesome")
//                Text("This above text is correct")
//                Image(systemName: "star.fill")
//                HStack {
//                    Button("TextLabel") {
//                        print("Button 1")
//                    }
//                    Button {
//                        print("Button 2")
//                    } label: {
//                        Image(systemName: "person.circle")
//                    }
//                }
//            }
//        }
//    }
//}

// Mini Challenge One

//struct ContentView: View {
//    let myRoutine: [String] = ["Wake up", "Brush Teeth", "Shower", "Breakfast", "Go to class"]
//    let myClasses: [String] = ["CS1331", "ECON2110", "CS2110"]
//    var body: some View {
//        VStack {
//            Spacer()
//            VStack {
//                Text("My Routine")
//                    .foregroundStyle(.white)
//                    .font(.title)
//                    .padding(.bottom, 10)
//                    .background(.gray)
//                VStack(alignment: .leading) {
//                    ForEach(myRoutine, id: \.self) { item in
//                        Text(item).foregroundStyle(.white)
//                    }
//
//                }
//            }
//            Spacer()
//            Text("Today's classes").foregroundStyle(.white)
//            HStack {
//                ForEach(myClasses, id: \.self) { item in
//                    Text(item)
//                        .foregroundStyle(.white)
//                        .padding(.trailing, 30)
//                        .background(.gray)
//                }
//            }.padding().background(.red)
//            Spacer()
//            Button("Click me to print hi") {
//                print("Hi")
//            }.frame(maxWidth: .infinity, alignment: .leading)
//            Spacer()
//        }.frame(width: UIScreen.main.bounds.width).background(.black)
//    }
//}


// Mini Challenge II
//struct ContentView: View {
//    var body: some View {
//        VStack {
//            Image(systemName: "cloud.sun")
//            Label("Is it sunny today", systemImage: "sun.min")
//            HStack {
//                Button {
//                    print("YEp!")
//                } label: {
//                    HStack {
//                        Text("Yep")
//                        Image(systemName: "face.smiling")
//                    }
//                }
//                Button {
//                    print("Nope")
//                } label: {
//                    HStack {
//                        Text("Nope")
//                        Image(systemName: "hand.thumbsdown")
//                    }
//                }
//            }
//        }
//    }
//}



//struct ContentView: View {
//    var body: some View {
//        Text("Hello")
//            .padding(10)
//            .background(.red)
//    }
//}
