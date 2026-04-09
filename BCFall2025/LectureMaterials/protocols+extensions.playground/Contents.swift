import UIKit

protocol Shape {
    var x: Double { get }
    var y: Double { get }
    var area: Double { get }
    
    func containsPoint(x: Double, y: Double) -> Bool
}

//Struct to define a circle entity
struct Circle: Shape {
    let x: Double
    let y: Double
    let radius: Double
    
    

    var area: Double {
        return Double.pi * radius * radius
    }

    func containsPoint(x: Double, y: Double) -> Bool {
        //code
        return false;
    }
    
    
}

//Struct to define a rectangle entity
struct Rectangle: Shape {
    let x: Double
    let y: Double
    let width: Double
    let height: Double

    var area: Double {
        return width * height
    }

    func containsPoint(x: Double, y: Double) -> Bool {
        //code
        return false
    }
}

// Initialize list of circles
var circles: [Circle] = []

// Initialize list of rectangles
var rectangles: [Rectangle] = []

var shapes: [Shape] = []

//create and add circles
var circle1: Circle = Circle(x: 0, y: 0, radius: 2)
var circle2: Circle = Circle(x: 2, y: 2, radius: 3)
shapes.append(circle1)
shapes.append(circle2)

//create and add rectangles
var rect1: Rectangle = Rectangle(x: 2, y: 1, width: 3, height: 2)
var rect2: Rectangle = Rectangle(x: 2, y: 3, width: 4, height: 1)
shapes.append(rect1)
shapes.append(rect2)

var totalAreas: Double = 0
for circle in shapes {
    totalAreas += circle.area
}
//for rectangle in rectangles {
//    totalAreas += rectangle.area
//}
print(totalAreas)

extension String {
    func containsWhitespace() -> Bool {
        for character in self {
            if character == " " {
                return true
            }
        }
        return false
    }
}

var test: String = "Alechance"
print(test.containsWhitespace())

extension Array {
    var isNotEmpty: Bool {
        return !self.isEmpty
    }
}

var emptyArray: [Int] = []
print(emptyArray.isNotEmpty)

protocol ElementCountable {
    var elementCount: Int { get }
}

extension Array: ElementCountable {
    var elementCount: Int {
        self.count
    }
}










//var greeting = "Hello, playground"
//
//protocol Shape {
//    var x: Double { get }
//    var y: Double { get }
//    var area: Double { get }
//    func containsPoint(x: Double, y: Double) -> Bool
//}
//
//struct Circle: Shape {
//    let x: Double
//    let y: Double
//    let radius: Double
//    
//    var area: Double {
//        return Double.pi * radius * radius
//    }
//    
//    func containsPoint(x: Double, y: Double) -> Bool {
//        //code
//        return false;
//    }
//}
//
//struct Rectangle: Shape {
//    let x: Double
//    let y: Double
//    let width: Double
//    let height: Double
//    
//    var area: Double {
//        return width * height
//    }
//    
//    func containsPoint(x: Double, y: Double) -> Bool {
//        //code
//        return false
//    }
//}
//
////var circles: [Circle] = [Circle(x: 0, y: 0, radius: 2), Circle(x: 2, y: 2, radius: 3)]
////var rectangles: [Rectangle] = [Rectangle(x: 2, y: 1, width: 3, height: 2), Rectangle(x: 2, y: 3, width: 4, height: 1)]
//var circle1: Shape = Circle(x: 0, y: 0, radius: 2)
//var circle2: Shape = Circle(x: 2, y: 2, radius: 3)
//var rect1: Shape = Rectangle(x: 2, y: 1, width: 3, height: 2)
//var rect2: Shape = Rectangle(x: 2, y: 3, width: 4, height: 1)
//
//var shapes: [Shape] = [circle1, circle2, rect1, rect2]
//var totalAreas: Double = 0
////for circle in circles {
////    totalAreas += circle.area
////}
////for rectangle in rectangles {
////    totalAreas += rectangle.area
////}
//for shape in shapes {
//    totalAreas += shape.area
//}
//print(totalAreas)
//
//extension String {
//    func containsWhitespace() -> Bool {
//        return self.contains(where: {char in
//            return char.isWhitespace
//        })
//    }
//}
//
//var str = "hel lo"
//print(str.containsWhitespace())
//
//extension Array {
//    var isNotEmpty: Bool {
//        return !self.isEmpty
//    }
//}
//
//var arr: [String] = ["a"]
//print(arr.isNotEmpty)
//
//protocol ElementCountable {
//    var elementCount: Int { get }
//}
//
//extension Array: ElementCountable {
//    var elementCount: Int {
//        self.count
//    }
//}
//
//
//print(arr.elementCount)
