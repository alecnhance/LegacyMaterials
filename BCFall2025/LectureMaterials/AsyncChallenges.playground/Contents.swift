import UIKit

// ASYNC ONE: MINI CHALLENGE ONE
//var greeting = "Hello, playground"
//
//let myNum: Int = 5
//
//var num: Int = 10
//
//let aNum = 0
//
//print(myNum)
//print(num)
//print(aNum)

//ASYNC ONE: MINI CHALLENGE TWO
//var myName: String = "alec"
//var myAge: Int = 20
//var intro: String = "Hello, my name is \(myName) and I'm \(myAge)"
//
//var friendName: String = "Luffy"
//var friendYear: String = "19th year"
//var friedsDay: String = "adventurous"
//
//var friendsIntro: String = "My friend's name is \(friendName), it's their \(friendYear) at life, and their day was \(friedsDay)."
//
//print(friendsIntro)
//
// ASYNC ONE: MINI CHALLENGE THREE
//var a: Int = 10
//var b: Int = 25
//var c: Int = a + b
//c += 10 // c = c + 10
////print(c)
//c *= 2 // c = c * 2
////print(c)
//c -= 7 // c = c -7
////print(c)
//var d: Int = c % 2
////print(d)
//

//ASYNC TWO: MINI CHALLENGE ONE
//if a > b {
//    print(a)
//} else {
//    print(b)
//}
//
//if a > b && a > c {
//    print(a)
//} else if b > a && b > c {
//    print(b)
//} else {
//    print(c)
//}
//
//if a % 2 == 0 {
//    print("iOS Club")
//} else {
//    "Unlucky"
//}
//
//guard a > b else {
//    print("oops")
//    fatalError()
//}


//ASYNC TWO: MINI CHALLENGE TWO
//var myCandies: [String] = []
//myCandies.append("No friend :(")
//var myCandiesSet: Set<String>
//myCandiesSet = Set(myCandies)
//myCandiesSet.formUnion(["Chocolate", "Caramel", "Strawberry"])
//
//var months: [Int: String] = [1: "January", 2: "February"]
//print(months)
//months[1] = "January"
//months[2] = "February"
//months[3] = "March"
//months[4] = "April"
//months[5] = "May"
//months[6] = "June"
//print(months)
//months[2] = "Short Month"
//print(months)
//print(months[14])


//ASYNC THREE: MINI CHALLENGE ONE
func findMinMax(numbers: [Int]) -> (Int, Int) {
    if numbers.isEmpty {
        return (0,0)
    }
    var currentMin: Int = numbers[0]
    var currentMax: Int = numbers[0]
    for num in numbers {
        if (num < currentMin) {
            currentMin = num
        }
        if (num > currentMax) {
            currentMax = num
        }
    }
    return (currentMin,currentMax)
}


var arr: [Int] = [12, -8, 10, 2, 05]
print(findMinMax(numbers: arr))
