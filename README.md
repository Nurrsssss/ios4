# 🎲 DiceeApp (UIKit, Swift)

A simple **iOS dice rolling app** built with **UIKit** and **Storyboard**.  
Tap the **Roll** button or shake your device to roll two dice!

---

## 🧱 Features

✅ Two dice that change faces randomly  
✅ "Roll" button with smooth animation and haptic feedback  
✅ Shake-to-Roll interaction (works on real iPhone)  
✅ Simple layout built with Storyboard (no constraints)  
✅ Clean Swift UIKit code for beginners

---

## 🧰 Technologies Used

- **Swift**
- **UIKit**
- **Xcode Storyboard**
- **UIAnimation + Haptic Feedback**

---

## 📱 How It Works

1. Press the **Roll** button → both dice change randomly.  
2. Shake the iPhone → same effect (automatic roll).  
3. Each dice face corresponds to images (`dice1` – `dice6`) stored in Assets.

---

## 🧩 Code Overview

```swift
@IBAction func rollButtonPressed(_ sender: UIButton) {
    rollDiceWithAnimation()
}

func rollDice() {
    leftDiceImageView.image = UIImage(named: diceImages.randomElement()!)
    rightDiceImageView.image = UIImage(named: diceImages.randomElement()!)
}

override func motionEnded(_ motion: UIEvent.EventSubtype, with event: UIEvent?) {
    if motion == .motionShake {
        rollDiceWithAnimation()
    }
}
