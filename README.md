# Hatch — macOS SwiftUI

A macOS SwiftUI port of the [Hatch](https://github.com/jsonjr123/hatch) egg-hatching animation, originally built with React + Framer Motion.

![macOS 14+](https://img.shields.io/badge/macOS-14%2B-blue) ![Swift 5.9](https://img.shields.io/badge/Swift-5.9-orange)

## What it does

1. **Landing screen** — Dark slate background, floating egg emoji, "Hatch" title, violet "Get started" button
2. **Hatch experience** — Meadow background, golden egg with glow, pulsing "Tap the egg" text
3. **Tap the egg** — Wobble animation escalates through 3 levels, crack lines appear with golden glow
4. **Screen shake** — At crack level 3, the entire view shakes
5. **Egg bursts** — White flash, shell pieces fly outward, energy ring expands, sparkles burst
6. **Creature reveal** — Purple dino springs in with bounce + breathing idle animation
7. **Toast** — "A new friend has hatched! 🐣"

## Stage State Machine

```
idle → wobble → crack → burst → reveal
```

## Build & Run

Requires **macOS 14 (Sonoma)** and **Xcode 15+** (Swift 5.9).

```bash
# Clone
git clone https://github.com/jsonjr123/hatch-macos.git
cd hatch-macos

# Open in Xcode
open Package.swift

# Or build from command line
swift build
swift run HatchApp
```

## Architecture

- **SwiftUI** with `@Observable` macro (Swift 5.9+)
- **MVVM** — `HatchViewModel` manages the state machine and timing
- **Modular** — `HatchExperience` is a self-contained view you can drop into any macOS app
- All particle effects (fireflies, petals, shell pieces, energy ring, sparkles, white flash) are pure SwiftUI

## Project Structure

```
Sources/HatchApp/
  HatchApp.swift              — @main App entry
  ContentView.swift           — Landing page
  Features/Hatch/
    HatchExperience.swift     — Main hatch view (self-contained)
    HatchViewModel.swift      — State machine + timing
    Components/
      Background.swift        — Meadow background
      EggView.swift           — Golden egg with cracks
      CreatureView.swift      — Dino reveal
      ParticleEffects.swift   — All particle systems
    Models/
      HatchStage.swift        — Stage enum
      HatchTiming.swift       — Timing constants
Resources/
  background.webp             — Meadow background image
  dino.webp                   — Purple dino creature
  egg.svg                     — Egg SVG (reference)
```

## License

MIT
