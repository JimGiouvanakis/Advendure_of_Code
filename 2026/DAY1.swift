import Playgrounds
import Foundation

#Playground {
    
    let fileURL = URL(filePath: #filePath)
        .deletingLastPathComponent()
        .appending(path: "input.txt")
    
    let input = try! String(contentsOf: fileURL, encoding: .utf8)
    
    let lines: [String] = input
        .split(whereSeparator: \.isNewline)
        .map(String.init)
    
    var result1: Int = 0
    var result2: Int = 0
    
    var counters: [String: Int] = [:]
    
    for line in lines {
        counters[line, default: 0] += 1
    }
    
    let sorted = counters.sorted(by:  { $0.value > $1.value })
    let sorted2 = counters.sorted(by:  { $0.value < $1.value })
    
    let count = counters.count
    
    let firstNumber = sorted[0].key
    let secondNumber = sorted[1].key
    let thirdNumber = sorted[2].key
    
    let lastNumber = sorted[count - 1].key
    let secondLastNumber = sorted[count - 2].key
    let thirdLastNumber = sorted[count - 3].key

    result1 = (Int(firstNumber) ?? 1) * (Int(secondNumber) ?? 1) * (Int(thirdNumber) ?? 1)
    result2 = (Int(lastNumber) ?? 1) * (Int(secondLastNumber) ?? 1) * (Int(thirdLastNumber) ?? 1)
    
    print(result1)
    print(result2)
}
