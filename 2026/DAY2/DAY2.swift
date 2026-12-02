import Playgrounds
import Foundation

#Playground {
    
    enum Letters: String {
        case red = "r"
        case orange = "o"
        case yellow = "y"
        case green = "g"
        case blue = "b"
        case violet = "v"
    }
    
    let fileURL = URL(filePath: #filePath)
        .deletingLastPathComponent()
        .appending(path: "input.txt")
    
    if let input = try? String(contentsOf: fileURL, encoding: .utf8) {

        var result: Int = 0
        var result2: Int = 0
        
        var redCounter: Int = 0
        var orangeCounter: Int = 0
        var yellowCounter: Int = 0
        var greenCounter: Int = 0
        var blueCounter: Int = 0
        var violetCounter: Int = 0
        
        var latestLetter: Letters = .red
        for letter in input {
            guard let enumLetter = Letters(rawValue: String(letter)) else { return }
            switch latestLetter {
            case .red:
                switch enumLetter {
                case .red:
                    result += 6
                case .orange:
                    result += 1
                case .yellow:
                    result += 2
                case .green:
                    result += 3
                case .blue:
                    result += 4
                case .violet:
                    result += 5
                }
            case .orange:
                switch enumLetter {
                case .red:
                    result += 5
                case .orange:
                    result += 6
                case .yellow:
                    result += 1
                case .green:
                    result += 2
                case .blue:
                    result += 3
                case .violet:
                    result += 4
                }
            case .yellow:
                switch enumLetter {
                case .red:
                    result += 4
                case .orange:
                    result += 5
                case .yellow:
                    result += 6
                case .green:
                    result += 1
                case .blue:
                    result += 2
                case .violet:
                    result += 3
                }
            case .green:
                switch enumLetter {
                case .red:
                    result += 3
                case .orange:
                    result += 4
                case .yellow:
                    result += 5
                case .green:
                    result += 6
                case .blue:
                    result += 1
                case .violet:
                    result += 2
                }
            case .blue:
                switch enumLetter {
                case .red:
                    result += 2
                case .orange:
                    result += 3
                case .yellow:
                    result += 4
                case .green:
                    result += 5
                case .blue:
                    result += 6
                case .violet:
                    result += 1
                }
            case .violet:
                switch enumLetter {
                case .red:
                    result += 1
                case .orange:
                    result += 2
                case .yellow:
                    result += 3
                case .green:
                    result += 4
                case .blue:
                    result += 5
                case .violet:
                    result += 6
                }
            }
            latestLetter = enumLetter
            
            switch enumLetter {
            case .red:
                redCounter += 1
            case .orange:
                orangeCounter += 1
            case .yellow:
                yellowCounter += 1
            case .green:
                greenCounter += 1
            case .blue:
                blueCounter += 1
            case .violet:
                violetCounter += 1
            }
        }
        print(result)
        
        
        /// Because in our scenarios the Blue Counter is Empty
        result2 = (redCounter * 6) + 5 + ((violetCounter - 1) * 6) + 4 + ((greenCounter - 1) * 6) + 5 + ((yellowCounter - 1) * 6) + 5 + ((orangeCounter - 1) * 6)
        
        print(result2)
    }
}

//red = 0
//oragne = 1
//yellow = 2
//green = 3
//blue = 4
//violet = 5
//
//roygbv
//
//roygbv = 6 + 1 + 1 + 1 + 1 + 1
//
//vbgyor = 5 + 5 + 5 + 5 + 5 + 5
//
//vvvvvv = 5 + 6 * 5
//


