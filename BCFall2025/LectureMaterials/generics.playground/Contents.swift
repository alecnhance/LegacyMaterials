import UIKit

func testFunc<E: Equatable>(input: [E]) -> Bool {
    for item in input {
        if item != input[0] {
            return false
        }
    }
    return true
}

var test1 = ["a", "a", "b"]
var test2 = [1, 1, 1]

print(testFunc(input: test1))
print(testFunc(input: test2))











































//var greeting = "Hello, playground"
//
//func nameOfFunc<T: Equatable>(inputArr: [T]) -> Bool {
//    if inputArr.count == 0 {
//        return true
//    }
//    let firstValue: T = inputArr[0]
//    for value in inputArr {
//        if value != firstValue {
//            return false
//        }
//    }
//    return true
//}
//
//var stringArr = ["a", "a", "a"]
//print(nameOfFunc(inputArr: stringArr))
//
//var intArr = [1, 1, 1]
//print(nameOfFunc(inputArr: intArr))
