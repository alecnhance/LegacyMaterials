import UIKit

var greeting = "Hello, playground"

var myHouse: String? = nil
var myTV: String?
//let myTVUNwrapped: String = myTV!
//let myHouseUnwrapped: String = myHouse!

//myTV = "LG"
//if let myHouseUnwrapped = myHouse {
//    print(myHouseUnwrapped)
//} else {
//    print("error")
//}
//
//if let myTVUnwrapped = myTV {
//    print(myTVUnwrapped)
//} else {
//    print("error")
//}
//
//
//if let myHouseUnwrapped = myHouse, let myTVUnwrapped = myTV {
//    print("Both have values \(myHouseUnwrapped) and \(myTVUnwrapped)")
//} else {
//    print("Error")
//}

//guard let myHouseUnwrapped = myHouse else {
//    print("Unavailable")
//    fatalError()
//}

//guard let myTVUnwrapped = myTV else {
//    print("Unavailable")
//    fatalError()
//}

//print(myTVUnwrapped)

var real: String = myTV ?? "No TV"
print(real)
