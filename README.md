# Moodboard

Moodboard is a native iOS palette studio. Type a mood, a feeling, or a short scene — “cozy”, or “rainy afternoon at a tiny bookstore” — and it generates five coordinated colors. Each swatch has a creative name and a hex code. Tap a swatch to copy that hex. Copy palette copies the whole set. Generate palette makes another variation, Surprise me fills in a scene, and Brighter, Softer, and More dramatic retune the same idea. A short note explains why the colors belong together.

There is no sign-in.

## Open and run

1. Open `Moodboard.xcodeproj` in Xcode 15 or later.
2. Select the Moodboard scheme and an iPhone simulator.
3. Run.

The project does not include a signing team or certificate. Simulator builds have code signing turned off. To run on a device, choose your team in the Moodboard target’s Signing & Capabilities. Keep that choice local.

## Tests

In Xcode, choose Product > Test (`Cmd+U`). The MoodboardTests target is hosted by the app.

From a machine with a Swift toolchain:

```sh
swift test
```

`swift test` builds the palette engine, models, and view model. It does not compile the SwiftUI screens; those need Xcode and the iOS SDK. On Linux, where Combine is not part of the toolchain, the view model uses a small stand-in so the same tests still run.

## Project layout

- `Moodboard/App` — app entry and the composition root
- `Moodboard/Features/Palette/Views` — SwiftUI screens
- `Moodboard/Features/Palette/ViewModels` — screen state
- `Moodboard/Features/Palette/Models` — palette, color, and mood types
- `Moodboard/Features/Palette/Services` — generation, naming, and copy protocols
- `Moodboard/Shared` — color math, contrast, and studio styling
- `MoodboardTests` — unit tests for generation and the view model
