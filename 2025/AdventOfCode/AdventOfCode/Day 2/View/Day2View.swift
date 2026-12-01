//
//  Day2View.swift
//  AdventOfCode
//
//  Created by Dimitris Giouvanakis on 13/1/26.
//

import SwiftUI

struct Day2View: View {
    
    @State private var viewModel: Day2ViewModel = .init()
    var body: some View {
        VStack {
            Text("The Answer in Part 1 is: \(viewModel.answerPart1)")
            Text("The Answer in Part 2 is: \(viewModel.answerPart2)")
        }
        .onAppear {
            viewModel.setUp()
        }
    }
}

#Preview {
    Day2View()
}
