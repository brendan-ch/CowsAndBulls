//
//  ContentView.swift
//  CowsAndBulls
//
//  Created by Brendan Chen on 2025.09.10.
//

import SwiftUI

enum GameState {
    case ongoing
    case won
    case lost
}

struct ContentView: View {
    @State private var guess = ""
    @State private var guesses: [String] = []
    @State private var answer = ""
    @State private var gameState: GameState = .ongoing
    @State private var currentNumberOfGuesses = 0
    
    private var isGameOver: Bool {
        gameState != .ongoing
    }

    // TODO: Honor this setting
    @AppStorage("maximumGuesses") private var maximumGuesses = 100
    
    @AppStorage("answerLength") private var answerLength = 4
    @AppStorage("enableHardMode") private var enableHardMode = false
    @AppStorage("showGuessCount") private var showGuessCount = false

    
    var body: some View {
        // Disable SwiftUI's automatic spacing, which works against
        // our padding that's part of the HStack
        VStack(spacing: 0) {
            HStack {
                TextField("Enter a guess…", text: $guess)
                    .onSubmit(submitGuess)
                Button("Go", action: submitGuess)
            }
            .padding()
            
            // Reminder that List has its own flexible frame,
            // allowing for window expansion
            List(0..<guesses.count, id: \.self) { index in
                let guess = guesses[index]
                let shouldShowResult = (enableHardMode == false) || (enableHardMode && index == 0)
                
                HStack {
                    Text(guess)
                    Spacer()
                    
                    if shouldShowResult {
                        Text(result(for: guess))
                    }
                }
            }
            .listStyle(.sidebar)
            
            if showGuessCount {
                Text("Guesses: \(guesses.count)")
                    .padding()
            }
        }
        // This changes our *window* title in this case
        .navigationTitle("Cows and Bulls")
        .frame(width: 250)
        .frame(minHeight: 250)
        .onAppear {
            startNewGame()
        }
        .onChange(of: answerLength) {
            startNewGame()
        }
        .alert("You win!", isPresented: .constant(gameState == .won)) {
            Button("OK", action: startNewGame)
        } message: {
            Text("Congratulations! You guessed in \(currentNumberOfGuesses) \(currentNumberOfGuesses == 1 ? "try" : "tries").")
        }
        .alert("You lost.", isPresented: .constant(gameState == .lost)) {
            Button("OK", action: startNewGame)
        } message: {
            Text("You ran out of guesses. Try again!")
        }
        .touchBar {
            HStack {
                Text("Guesses: \(guesses.count)")
                    .touchBarItemPrincipal()
                Spacer(minLength: 200)
            }
        }
    }
    
    func submitGuess() {
        guard Set(guess).count == answerLength,
              guess.count == answerLength,
              !guesses.contains(guess) else {
            return
        }
        
        let badCharacters = CharacterSet(charactersIn: "0123456789").inverted
        guard guess.rangeOfCharacter(from: badCharacters) == nil else {
            return
        }
        
        guesses.insert(guess, at: 0)
        currentNumberOfGuesses += 1
        
        if result(for: guess).contains("\(answerLength)b") {
            gameState = .won
        } else if currentNumberOfGuesses >= maximumGuesses {
            gameState = .lost
        }
        
        guess = ""
    }
    
    func result(for guess: String) -> String {
        var bulls = 0
        var cows = 0
        
        let guessArray = Array(guess)
        let answerArray = Array(answer)
        
        for (index, letter) in guessArray.enumerated() {
            if index < answerArray.endIndex && answerArray[index] == letter {
                bulls += 1
            } else if answerArray.contains(letter) {
                cows += 1
            }
        }
        
        return "\(bulls)b \(cows)c"
    }
    
    func startNewGame() {
        guard answerLength >= 3 && answerLength <= 8 else {
            return
        }
        
        guess = ""
        guesses.removeAll()
        answer = ""
        currentNumberOfGuesses = 0
        gameState = .ongoing
        
        // Create range containing digits 0-9
        let range = (0...9).shuffled()
        
        for i in 0..<answerLength {
            answer += "\(range[i])"
        }
    }
}

#Preview {
    ContentView()
}
