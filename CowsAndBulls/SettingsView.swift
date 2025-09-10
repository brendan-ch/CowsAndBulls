//
//  SettingsView.swift
//  CowsAndBulls
//
//  Created by Brendan Chen on 2025.09.10.
//

import SwiftUI

struct SettingsView: View {
    @AppStorage("maximumGuesses") private var maximumGuesses = 100
    @AppStorage("answerLength") private var answerLength = 4
    @AppStorage("enableHardMode") private var enableHardMode = false
    @AppStorage("showGuessCount") private var showGuessCount = false
    
    var body: some View {
        TabView {
            // A special List designed for data entry
            Tab("Game", systemImage: "number.circle") {
                Form {
                    TextField("Maximum guesses", value: $maximumGuesses, format: .number)
                        .help("The maximum number of answers you can submit. Changing this will immediately restart the game.")
                    
                    TextField("Answer length", value: $answerLength, format: .number)
                        .help("The length of the number stirng to guess. Changing this will immediately restart the game.")
                    
                    Toggle("Show correct answers", isOn: .constant(false))
                    
                    if answerLength < 3 || answerLength > 8 {
                        Text("Must be between 3 and 8")
                            .foregroundStyle(.red)
                    }
                }
            }
            
            Tab("Advanced", systemImage: "gearshape.2") {
                Form {
                    Toggle("Enable hard mode", isOn: $enableHardMode)
                        .help("This shows the cows and bulls for only the most recent guess.")
                    
                    Toggle("Show guess count", isOn: $showGuessCount)
                        .help("Add a footer below your guesses showing the total.")
                }
            }
        }
        .padding()
        .frame(width: 400)
    }
}

#Preview {
    SettingsView()
}
