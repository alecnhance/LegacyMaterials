//import UIKit
//
//var greeting = "Hello, playground"
//
//enum TimeError: Error {
//    case hourError, minuteError
//}
//
//func makeTimeString(hour: Int, minute: Int) throws -> String {
//    if hour < 0 || hour > 23 {
//        throw TimeError.hourError
//    }
//    if minute < 0 || minute > 59 {
//        throw TimeError.minuteError
//    }
//    return String(format: "%d:%d", hour, minute)
//}
//
//print(try! makeTimeString(hour: -1, minute: 59))

enum PurchaseError: Error {
    case insufficientFunds, outOfStock
}

let clothingCatalog: [String: Int] = ["Sweater": 50, "Jeans": 25, "Hoodie": 45, "Raincoat": 35]
func makePurchase(item: String, funds: Int) throws -> Int {
    guard let existingPrice = clothingCatalog[item] else {
        throw PurchaseError.outOfStock
    }
    guard funds >= existingPrice else {
        throw PurchaseError.insufficientFunds
    }
    return funds / existingPrice
}

func printPurchase(item: String, funds: Int) {
    do {
        print(try makePurchase(item: item, funds: funds))
    } catch PurchaseError.insufficientFunds {
        print("insufficient funds")
    } catch PurchaseError.outOfStock {
        print("Out of stock")
    } catch {
        print("Other error")
    }
}

printPurchase(item: "Hoodie", funds: 130)

let num: Int? = try? makePurchase(item: "Jeans", funds: 20)
