//
//  ContentView.swift
//  RockPaperScissors
//
//  Created on 04/04/2026.
//

import SwiftUI

struct TextGreen : View {
    
    var text: String = ""
    var body: some View {
        Text ("\(text)")
            .foregroundColor(Color.init(red: 0.3, green: 0.5, blue: 0.3))
    }
}

struct TextTitle : View {
    
    var text: String = ""
    var body: some View {
        Text ("\(text)")
            .foregroundColor(Color.init(red: 0.8, green: 0.5, blue: 0.5))
    }
}

struct GreenButton: View {
    var text: String = ""
    var function: ()->Void
    var body: some View {
        Button(action: {
            function()
        }, label: {
            Text("\(text)")
                .foregroundColor(.white)
                .padding(.horizontal, 5)
                .padding(.vertical, 2)
                .fontWeight(.semibold)
                .background(Color.init(red: 0.3, green: 0.5, blue: 0.3), in: .rect(cornerRadius: 7.0))
        })
    }
}

struct ContentView: View {
    private var choices = ["Rock", "Paper", "Scissors"]
    @State var score = 0
    @State var selectedOption = ""
    @State var opponentOption = ""
    @State var showEndRoundScreen = false
    @State var showEndGameScreen = false
    @State var endRoundMessage = ""
    //Array for rock, paper and scissors as string
    //var for counting round
    //var for score
    //var for selected picker option
    //bool to show user win/lose interface
    //var to display user win/user lose text
    //It'll be a pale green, dark green title "Rock, Paper or Scissors?"
    //Info panel that gives an alert explaining the rules
    //A segmented picker for Rock, paper or scissors and a Shoot! button
    //On pressure shoot, random 1..3 and with that, switchcase on whether you beat the computer and if you were supposed to
    //Depending on both of these, A text view near the submit button changes, and the Submit button becomes Next button(?)
    //function for end of round and end of game
    
    @State var round : Int = 1
    var winOrLose : String {
        round % 2 == 0 ? "Win" : "Lose"
    }
    var body: some View {
        ZStack {
            Color.init(red: 0.9, green: 1.0, blue: 0.9).ignoresSafeArea()
            VStack {
                TextTitle(text: "Rock, Paper or Scissors?")
                    .font(.largeTitle.weight(.heavy))
                    .padding(.vertical, -10)
                Divider()
                TextGreen(text: "Round \(round): Try to \(winOrLose)!")
                    .font(.title.weight(.semibold))
                    .underline()
                    .padding(.bottom, 20)
                HStack {
                    TextGreen(text: "Your Choice")
                        .font(.title2)
                    Spacer()
                }
                HStack {
                    Picker("", selection: $selectedOption) {
                                    ForEach(choices, id: \.self) {
                                        Text($0)
                                            .foregroundColor($0 == selectedOption ? .green : .black)
                                    }
                                }
                                .pickerStyle(.segmented)
                    Spacer()
                    GreenButton(text: "Submit", function: submitButton)
                        .disabled(showEndRoundScreen)
                }
                HStack {
                    Spacer()
                    TextGreen(text: "Opponent's Choice")
                        .font(.title2)
                }
                HStack {
                    Spacer()
                    Picker("", selection: $opponentOption) {
                        ForEach(choices, id: \.self) {
                            Text($0)
                                .foregroundColor($0 == opponentOption ? .red : .black)
                        }
                    }
                    .pickerStyle(.segmented)
                    .frame(width: 315)
                }
                if showEndGameScreen {
                    TextTitle(text: "Game Over!\nYour Score was \(score)!")
                        .font(.largeTitle.weight(.bold))
                    GreenButton(text: "Play Again!", function: endGame)
                }
                else {
                    TextGreen(text: "Score: \(score)")
                        .font(.title3.weight(.bold))
                }
                Divider()
                if showEndRoundScreen {
                    TextTitle(text: "\(endRoundMessage)")
                        .font(.title3)
                    GreenButton(text: "Next Round", function: nextRound)
                }
                Spacer()
            }
            .padding()
        }
    }
    
    func endGame () {
        round = 0
        showEndGameScreen = false
        showEndRoundScreen = false
        score = 0
    }
    
    func nextRound () {
        showEndRoundScreen = false
        opponentOption = ""
        selectedOption = ""
        if round + 1 == 9 {
            showEndGameScreen = true
        }
        else {
            round = round + 1
        }
    }
    
    func submitButton () {
        let opponent = Int.random(in: 0...2)
        opponentOption = choices[opponent]
        if opponentOption == selectedOption {
            endRoundMessage = "Its a Tie! the round is Lost!"
            showEndRoundScreen = true
            return
        }
        switch selectedOption {
            case "Rock":
                switch opponentOption {
                    case "Paper":
                        endRoundMessage = winOrLose == "Win" ? "You lost!" : "You win!"
                        score = winOrLose == "Win" ? score : score + 1
                    case "Scissors":
                        endRoundMessage = winOrLose == "Win" ? "You win!" : "You lose!"
                        score = winOrLose == "Win" ? score + 1 : score
                    default:
                        endRoundMessage = "How did you get here?"
                }
            case "Paper":
                switch opponentOption {
                    case "Rock":
                        endRoundMessage = winOrLose == "Win" ? "You win!" : "You lose!"
                        score = winOrLose == "Win" ? score + 1 : score
                    case "Scissors":
                        endRoundMessage = winOrLose == "Win" ? "You lose!" : "You win!"
                        score = winOrLose == "Win" ? score : score + 1
                    default:
                        endRoundMessage = "How did you get here?"
                }
            case "Scissors":
                switch opponentOption {
                    case "Rock":
                    endRoundMessage = winOrLose == "Win" ? "You lose!" : "You win!"
                    score = winOrLose == "Win" ? score : score + 1
                    case "Paper":
                    endRoundMessage = winOrLose == "Win" ? "You win!" : "You lose!"
                    score = winOrLose == "Win" ? score + 1 : score
                    default:
                    endRoundMessage = "How did you get here?"
                }
            default:
                endRoundMessage = "Please select an option: Rock, Paper or Scissors?"
        }
        showEndRoundScreen = true
    }
}

#Preview {
    ContentView()
}
