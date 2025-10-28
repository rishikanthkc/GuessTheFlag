//
//  ContentView.swift
//  GuessTheFlag
//
//  Created by Rishikanth K C on 28/10/25.
//

import SwiftUI

struct ContentView: View {
    
    @State private var countries = ["Estonia", "France", "Germany","Ireland", "Italy", "Nigeria", "Poland", "Spain", "UK", "Ukraine", "US"].shuffled()
    @State private var correctAnswer = Int.random(in: 0...2)
    @State private var scoreTitle = ""
    @State private var showingScore = false
    @State private var userScore = 0
    @State private var selectedAnswer = 0
    @State private var questionNo = 0
    @State private var gameOver = false
    var body: some View {
        ZStack {
            RadialGradient(stops: [.init(color: Color(red: 0.1, green: 0.2, blue: 0.45), location: 0.3), .init(color: Color(red: 0.76, green: 0.15, blue: 0.26), location: 0.3),], center: .top, startRadius: 200, endRadius: 400)
                .ignoresSafeArea()
            VStack {
                Spacer()
                Text("Guess The Flag")
                    .foregroundStyle(.white)
                    .font(.largeTitle.bold())
                VStack(spacing: 15) {
                    
                    VStack {
                        Text("Tap the flag of")
                            .foregroundStyle(.secondary)
                            .font(Font.subheadline.weight(.semibold))
                        
                        Text(countries[correctAnswer])
                            .foregroundStyle(.secondary)
                            .font(Font.largeTitle.weight(.heavy))
                    }
                    
                    ForEach(0..<3) { number in
                        Button { flagTapped(number) } label: {
                            Image(countries[number])
                                .clipShape(.capsule)
                                .shadow(radius: 5)
                        }
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 20)
                .background(.regularMaterial)
                .clipShape(.rect(cornerRadius: 20))
                Spacer()
                Spacer()
                Text("Your Score is \(userScore)")
                    .foregroundStyle(.white)
                    .font(.title.bold())
                Spacer()
            }
            .padding()
        }
        .alert(scoreTitle, isPresented: $showingScore) {
            Button("Continue", action: askQuestion)
        } message: {
            if scoreTitle == "Correct" {
                Text("Your score is \(userScore)")
            } else if scoreTitle == "Incorrect" {
                Text("Wrong! That's the flag of \(countries[selectedAnswer])")
            }
        }
        .alert("Game Over", isPresented: $gameOver) {
            Button("Play Again") {
                gameOver = false
                userScore = 0
                questionNo = 0
                askQuestion()
            }
        }
    }
    
    func flagTapped(_ number: Int) {
        if number == correctAnswer {
            scoreTitle = "Correct"
            userScore += 1
        } else {
            scoreTitle = "Incorrect"
        }
        showingScore = true
        selectedAnswer = number
        questionNo += 1
    }
    
    func askQuestion() {
        if questionNo <= 7 {
            countries.shuffle()
            correctAnswer = Int.random(in: 0...2)
        } else {
            gameOver = true
        }
    }
}


#Preview {
    ContentView()
}
