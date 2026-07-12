# MenuBarKit

Reusable helpers for macOS menu-bar (`LSUIElement`) apps. Shared across personal
apps (Umbra, Blink, …) so the "help users find your menu-bar icon" flow only
lives in one place.

## MenuBarHint

A launch banner + "Where's the icon?" help dialog.

```swift
import MenuBarKit

MenuBarHint.showLaunchBanner(
    MenuBarHintConfig(
        appName: "Umbra",
        icon: NSImage(named: "AppIcon") ?? NSImage(),
        lookForText: "Look for the sphere in your menu bar.",
        accent: .white, onAccent: .black,
        fallback: .init(label: "Open Umbra controls", systemImage: "slider.horizontal.3") {
            // guaranteed entry point if the icon stays hidden
        }))
```

- **Launch banner** — a top-right floating panel confirming the app is running,
  with a pulsing arrow toward the menu bar. Its own window, so it shows even when
  the icon is hidden by the notch / overflow / a menu-bar manager.
- **"Can't find it"** opens a help dialog: a notch diagram, why icons hide, how to
  recover them, and your optional fallback entry point.

Call `MenuBarHint.showLaunchBanner(_:)` on launch or once onboarding finishes.

Requires macOS 13+.
