import Playgrounds
import Foundation

#Playground {
    
    let fileURL = URL(filePath: #filePath)
        .deletingLastPathComponent()
        .appending(path: "input.txt")
    
    if let input = try? String(contentsOf: fileURL, encoding: .utf8) {
        
        let lines = input.components(separatedBy: .newlines)
        
        var dictionary: [Int : [Int]] = [:]
        
        for (lineIndex, line) in lines.enumerated() {
            var hastagsPosition: [Int] = []
            for (index, char) in line.enumerated() {
                if char == "#" {
                    hastagsPosition.append(Int(index))
                }
            }
            dictionary[lineIndex] = hastagsPosition
        }
        
        let sorted = dictionary.sorted { $0.key < $1.key }
        
        var finalNumber: Int = 0
        
        for (lineNumber, hastagsNumbers) in sorted {
            for (index, number) in hastagsNumbers.enumerated() {
                for everyIndex in index...hastagsNumbers.count {
                    if index + 1 < hastagsNumbers.count && everyIndex < hastagsNumbers.count && Int(index) != Int(everyIndex) {
                        
                        let difference =  hastagsNumbers[everyIndex] - hastagsNumbers[index]
                        
                        let nextCheck = lineNumber + difference
                        if difference <= sorted.count - 1 && nextCheck <= sorted.count - 1 {
                            let possibleHastagsNumber = sorted[nextCheck].value
                            if possibleHastagsNumber.contains(hastagsNumbers[everyIndex]) &&  possibleHastagsNumber.contains(hastagsNumbers[index]) {
//                                print("We checking the number \(hastagsNumbers[index]) with the \(hastagsNumbers[everyIndex]) for line \(lineNumber) with the line \(nextCheck)")
                                finalNumber += 1
                            }
                        }
                    }
                }
            }
        }
        
        print(finalNumber)
        
        print("-------------------------")
    }
}
