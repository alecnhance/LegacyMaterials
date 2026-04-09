//import UIKit
//
//func sayHello() -> Void {
//    print("Hello")
//}
//
//var greet: (() -> Void) = sayHello
//greet
//greet()
//
//let sayHelloClosure = { print("hello there")}
//sayHelloClosure()
//
//let sayHelloClosureWithParameter:  ((String) -> (Void)) = { text in
//    print("Hello there \(text)")
//}
//
//sayHelloClosureWithParameter("Monkey")
//
////let sayHelloClosureWithParameterAndRet: ((String) -> (String)) { text in
////    return "Hello there \(text)"
////}
//
//let sayHelloClosureWithParameterAndRet: (String) -> (String) = { text in
//    return "Hello there, \(text)"
//}
//
//sayHelloClosureWithParameterAndRet("Giraffe")
//
//
//func mySeatingArrangement(neigherbors: ([String]) -> ()) {
//    print("I set next to: ")
//    neigherbors(["Name1", "Name2", "Name 3"])
//}
//
//mySeatingArrangement(neigherbors: { arr in
//    print(arr.joined(separator: ", "))
//    print(arr[0])
//})
//
//mySeatingArrangement(neigherbors: { arr in
//    print(arr[0])
//})
//
////var fire30Fibonacci
////var range = 0..<30
////for num in range {
////    print(num)
////    
////}
////
//////let exampleRange = range.map { number -> Int in
//////    return number * 2
//////}
//
//
//






















var range = 0..<30

let exampleRange = range.map { number -> Int in
    return number * 2
}
print(exampleRange)

let first30Fibonacci = range.map { number -> Int in
    var first = 0
    var second = 1
    for _ in 0..<number {
        let prev = first
        first = second
        second = prev + first
    }
    return first
}

print(first30Fibonacci)

//let sayHelloClosureWithParameter: (String) -> Void = { text in
//    print("Hello there, \(text)")
//}
//
//sayHelloClosureWithParameter("Monkey")
//
//let sayHelloClosureWithParameterAndRet: (String) -> (String) = { text in
//    return "Hello there, \(text)"
//}
//sayHelloClosureWithParameterAndRet("Giraffe")
//
//func mySeatingArrangement(neighbors: ([String]) -> ()) -> Void {
//    neighbors(["Alice", "Bob", "Charlie"])
//}
//
//mySeatingArrangement { names in
//    print("I sit next to " + names.joined(separator: ", "))
//}
//
//mySeatingArrangement(neighbors: { names in
//    print("I sit next to " + names.joined(separator: ", "))
//})






//struct Circle {
//    var radius: Int
//    var diameter: Int {
//        radius * 2
//    }
//}
//
//var circle = Circle(radius: 5)
//print(circle.diameter)
//
//
////MVVM Discussion
//struct Student {
//    var name: String
//    var age: Int
//    var year: Int
//    var hours: Int
//}
//
//struct Class {
//    var hours: Int
//    var discipline: Int
//    var Gpa: Int
//}
//
//struct Professors {
//    var name: Int
//    var numClasses: Int
//    var tenure: Int
//    var schools: [String]
//}
//
//class ViewModel {
//    var scheduledClasses: [Class]
//    
//    init(scheduledClasses: [Class]) {
//        self.scheduledClasses = scheduledClasses
//    }
//    
//    func addClass(classToAdd: Class) {
//    }
//    
//    func removeClass(classToRemove: Class) {
//    }
//    
//    func searchDatabaseForClass(keyword: String) {
//    }
//}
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
//// Declare and initialize a range [0, 30)
////let range = 0..<30
//
//// Map the range to Fibonacci numbers
////let first30Fibonacci = range.map { number -> Int in
//    var first = 0
//    var second = 1
//    for _ in 0..<number {
//        let prev = first
//        first = second
//        second = prev + first
//    }
//    return first
//}
//
//print(first30Fibonacci)












