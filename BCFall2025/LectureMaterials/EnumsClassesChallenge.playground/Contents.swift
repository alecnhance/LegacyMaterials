import UIKit

var greeting = "Hello, playground"
print("asdfasd)")

enum Season {
    case spring(manyFlowersOutside: Bool), autumn(leavesTurnedOrange: Bool), summer(iceCreamNeeded: Bool), winter(isSnowing: Bool, temp: Int)
    
    func get() -> Bool {
        switch self {
        case .spring(let manyFlowersOutside):
            return manyFlowersOutside
        case .autumn(let leavesTurnedOrange):
            return leavesTurnedOrange
        case .summer(let iceCreamNeeded):
            return iceCreamNeeded
        case .winter(let temp, let isSnowing):
            return temp
        }
    }
}

var currentSeason1: Season = .winter(isSnowing: false, temp: 10)
print(currentSeason1.get())

class Animal {
    var name: String
    var aggressionLevel: Int
    var hasClaws: Bool
    
    init(name: String, aggressionLevel: Int, hasClaws: Bool) {
        self.name = name
        self.aggressionLevel = aggressionLevel
        self.hasClaws = hasClaws
    }
}

var animalA: Animal = Animal(name: "name1", aggressionLevel: 10, hasClaws: false)
var animalB: Animal = animalA
animalA.aggressionLevel = 100
print(animalA.aggressionLevel)
print(animalB.aggressionLevel)


















//enum Season {
//    case spring(manyFlowersOutside: Bool), summer(iceCreamNeeded: Bool), autumn(leavesTurnedOrange: Bool), winter(isSnowing: Bool, temp: Int)
//    func get() -> Bool {
//        switch self {
//        case .spring(let manyFlowersOutside):
//            return manyFlowersOutside
//        case .summer(let iceCreamNeeded):
//            return iceCreamNeeded
//        case .autumn(let leavesTurnedOragne):
//            return leavesTurnedOragne
//        case .winter(let isSnowing, let temp):
//            return isSnowing
//        }
//    }
//}

//var currentSeason: Season = .spring(manyFlowersOutside: false)
//print(currentSeason.get())
//
//class Animal {
//    var name: String
//    var aggressionLevel: Int
//    var hasClaws: Bool
//    
//    init(name: String, aggressionLevel: Int, hasClaws: Bool) {
//        self.name = name
//        self.aggressionLevel = aggressionLevel
//        self.hasClaws = hasClaws
//    }
//}
//
//var animal1: Animal = Animal(name: "Fletcher", aggressionLevel: 10, hasClaws: false)
//var animal2: Animal = animal1
//animal1.name = "new name"
//print(animal1.name)
//print(animal2.name)

enum Color {
    case red, blue, green, yellow
}

struct Ball {
    var diameter: Int
    var color: Color
}

var ball1: Ball = Ball(diameter: 10, color: .red)
var ball2: Ball = ball1
ball1.diameter = 20
print(ball1.diameter)
print(ball2.diameter)


















//enum Season {
//    case spring(manyFlowersOutside: Bool), summer(iceCreamNeeded: Bool), autumn(leavesTurnedOrange: Bool), winter(isSnowing: Bool, temp: Int)
//    func get() -> Bool {
//        switch self {
//        case .spring(let manyFlowers):
//            return manyFlowers
//        case .winter(let isSnowing, let temp):
//            return isSnowing
//        case .summer(let iceCreamNeeded):
//            return iceCreamNeeded
//        case .autumn(let leavesTurnedOrange):
//            return leavesTurnedOrange
//        }
//    }
//}
//
//var currentSeason: Season = .spring(manyFlowersOutside: false)

print(currentSeason.get())

//class Animal {
//    var name: String
//    var aggressionLevel: Int
//    var hasClaws: Bool = false
//    
//    init(name: String = "default", aggressionLevel: Int, hasClaws: Bool) {
//        self.name = name
//        self.aggressionLevel = aggressionLevel
//        self.hasClaws = hasClaws
//    }
//    
//    init(name: String, aggressionLevel: Int) {
//        self.name = name
//        self.aggressionLevel = aggressionLevel
//    }
//}
//
//var myPet: Animal = Animal(name: "Bane", aggressionLevel: 2)
//print(myPet.name)
//print(myPet.aggressionLevel)
//print(myPet.hasClaws)
//
//var otherPet = myPet
//otherPet.aggressionLevel = 50
//
//print(myPet.aggressionLevel)
//
//
//enum Color {
//    case red, blue, green, yellow, black, white
//}
//
//struct Ball {
//    var diameter: Int
//    var Color: Color
//}
//
//var myBall: Ball = Ball(diameter: 10, Color: .blue)
//var otherBall: Ball = myBall
//otherBall.diameter = 20
//print(myBall.diameter)
//print(otherBall.diameter)
