//
//  Day2ViewModel.swift
//  AdventOfCode
//
//  Created by Dimitris Giouvanakis on 13/1/26.
//

import SwiftUI

@MainActor
@Observable
final class Day2ViewModel {
    
    var answerPart1: Int = 0
    var answerPart2: Int = 0
    var points: Int = 50
    
    var testData: [String] = ["11-22","95-115","998-1012","1188511880-1188511890","222220-222224","1698522-1698528","446443-446449","38593856-38593862","565653-565659","824824821-824824827","2121212118-2121212124"]
    
    var shortTestData: [String] = ["11-22","95-115","998-1012"]
    
    func setUp() {
        self.readData()
    }
    
    private func readData() {
        
        if let filepath = Bundle.main.path(forResource: "Day2Data", ofType: "txt") {
            let contents = try? String(contentsOfFile: filepath, encoding: .utf8)
            guard let splitedContent = contents?.split(separator: ",").map(String.init) else { return }
            self.calculatePart1(ranges: splitedContent)
            self.calculatePart2(ranges: splitedContent)
        } else {
            print("File not found")
        }
    }
    
    private func calculatePart1(ranges: [String]) {
        var status: Bool = false
        print(ranges.count)
//        for range in self.testData {
        for range in ranges {
            let splitedRange = range.split(separator: "-").map(String.init)
            guard let startingID = Int(splitedRange[0]) else { return }
            guard let endingID = Int(splitedRange[1]) else { return }
            for id in startingID...endingID {
                let digits = String(id).compactMap { $0.wholeNumberValue }
                
                if digits.count % 2 == 0 {
                    let firstHalf = digits[0..<digits.count/2]
                    let secondHlaf = digits[digits.count/2..<digits.count]
                    
                    if firstHalf == secondHlaf {
                        status = true
                    }
                }
                
                if status {
                    self.answerPart1 += id
                    status = false
                }
            }
        }
        
        print("My Answer in Part 1 -> \(self.answerPart1)")
    }
    
    private func calculatePart2(ranges: [String]) {
        var status: Bool = false
        print(ranges.count)
        for range in self.testData {
//        for range in ranges {
            let splitedRange = range.split(separator: "-").map(String.init)
            guard let startingID = Int(splitedRange[0]) else { return }
            guard let endingID = Int(splitedRange[1]) else { return }
            for id in startingID...endingID {
                let digits = String(id).compactMap { $0.wholeNumberValue }
                
                if digits.count % 2 == 0 {
                    let firstHalf = digits[0..<digits.count/2]
                    let secondHlaf = digits[digits.count/2..<digits.count]
                    
                    if firstHalf == secondHlaf {
                        status = true
                    }
                }
                
                if status {
                    self.answerPart2 += id
                    status = false
                }
            }
        }
        
        print("My Answer in Part 2 -> \(self.answerPart2)")
    }
}

