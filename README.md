# Rock Paper Scissors

A SwiftUI game where you play Rock, Paper, Scissors against the computer across eight rounds — with a twist.

## How It Works

Each round tells you whether you need to **win** or **lose**:

- **Odd rounds** (1, 3, 5, 7): try to **lose**
- **Even rounds** (2, 4, 6, 8): try to **win**

Pick Rock, Paper, or Scissors, then tap **Submit**. The opponent's choice is revealed, and you see whether you succeeded. Ties count as a lost round.

Your score increases when you meet the round's goal. After eight rounds, the game ends and you can play again.

## Requirements

- macOS with [Xcode](https://developer.apple.com/xcode/) installed
- iOS Simulator or a physical Apple device (depending on your project target)

## Getting Started

1. Clone the repository.
2. Open `RockPaperScissors.xcodeproj` in Xcode.
3. Select a simulator or device.
4. Press **Run** (⌘R).

## Project Structure

```
RockPaperScissors/
├── RockPaperScissors/          # SwiftUI app source
│   ├── RockPaperScissorsApp.swift
│   ├── ContentView.swift
│   └── Assets.xcassets
└── RockPaperScissors.xcodeproj
```

## License

This project is not distributed under a public license. See the local `LICENSE` file in your working copy for terms that apply to your use.
