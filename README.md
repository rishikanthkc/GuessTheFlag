# GuessTheFlag 🏁

A fun and educational iOS trivia game built with **SwiftUI** where players test their knowledge of world flags. Challenge yourself to identify flags from different countries and see how high you can score!

## 🎮 Game Features

- **Interactive Flag Quiz**: Choose the correct flag from three options based on the given country name
- **Score Tracking**: Real-time score display with feedback for each answer
- **8-Question Game**: Complete rounds with 8 carefully selected questions
- **Beautiful UI**: Modern SwiftUI interface with radial gradient background and smooth animations
- **Instant Feedback**: Get immediate results showing whether your answer was correct or incorrect
- **Play Again**: Restart the game anytime to beat your previous score

## Screenshots
<div align="center">

| View 1 | View 2 |
|-------------------|-------------------|
| <img width="472" height="881" alt="Screenshot 2025-10-28 at 5 45 29 PM" src="https://github.com/user-attachments/assets/c850c9ab-27b3-4c28-85cb-0f75c7a08877" /> | <img width="472" height="881" alt="Screenshot 2025-10-28 at 5 46 10 PM" src="https://github.com/user-attachments/assets/84f21305-5db0-4374-9144-9e242650ac28" /> |

</div>

## 🎯 How to Play

1. Launch the app to see the main game screen
2. Read the country name displayed at the top
3. Tap on the flag you think belongs to that country
4. Get instant feedback with your current score
5. Continue through all 8 questions
6. View your final score and choose to play again

## 🌍 Countries Featured

The game includes flags from these countries:

- Estonia 🇪🇪
- France 🇫🇷
- Germany 🇩🇪
- Ireland 🇮🇪
- Italy 🇮🇹
- Nigeria 🇳🇬
- Poland 🇵🇱
- Spain 🇪🇸
- United Kingdom 🇬🇧
- Ukraine 🇺🇦
- United States 🇺🇸


## 📱 Technical Details

- **Platform**: iOS
- **Framework**: SwiftUI
- **Language**: Swift
- **Xcode Project**: Native iOS application
- **UI Components**: Radial gradients, buttons, alerts, and custom styling
- **State Management**: Uses `@State` property wrappers for reactive UI updates


## 🏗️ Project Structure

```
GuessTheFlag/
├── GuessTheFlag/
│   ├── ContentView.swift      # Main game logic and UI
│   ├── GuessTheFlagApp.swift  # App entry point
│   └── Assets.xcassets/       # Flag images and app assets
└── GuessTheFlag.xcodeproj/    # Xcode project configuration
```


## 🛠️ Installation \& Setup

1. Clone the repository:

```bash
git clone https://github.com/rishikanthkc/GuessTheFlag.git
```

2. Open the project in Xcode:

```bash
cd GuessTheFlag
open GuessTheFlag.xcodeproj
```

3. Select your target device or simulator
4. Build and run the project (⌘+R)

## 🎨 UI Highlights

- **Radial Gradient Background**: Eye-catching blue to red gradient
- **Material Design Elements**: Semi-transparent backgrounds with blur effects
- **Capsule-shaped Flag Images**: Rounded flag displays with shadow effects
- **Alert-based Feedback**: Native iOS alerts for game interactions
- **Responsive Layout**: Adaptive spacing and sizing for different screen sizes


## 📊 Game Logic

The app implements several key features:

- Random flag selection and shuffling for each question
- Score increment system (+1 for correct answers)
- Question counter with 8-question limit
- Game over detection and restart functionality
- Incorrect answer feedback showing the correct country name


## 🚀 Future Enhancements

Potential improvements could include:

- Difficulty levels with more countries
- Timed challenges
- Leaderboard and high score persistence
- Sound effects and haptic feedback
- More detailed statistics and analytics


## 📄 License

This project is available for educational and personal use.

***

*Test your geography knowledge and have fun learning about world flags! 🌎*

