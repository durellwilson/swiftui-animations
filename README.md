# ✨ SwiftUI Animations

Production-ready animation patterns for iOS 17+

## Features

- 🎯 Spring animations
- 🔘 Animated buttons
- ✨ Shimmer effects
- 🎨 Custom transitions

## Usage

```swift
import SwiftUIAnimations

// Smooth spring animation
Text("Hello")
    .animation(.smooth, value: isVisible)

// Animated button
AnimatedButton(action: { print("Tapped") }) {
    Text("Press Me")
}

// Shimmer effect
Text("Loading...")
    .shimmer()
```

Built for Detroit UI/UX developers! 🎨
