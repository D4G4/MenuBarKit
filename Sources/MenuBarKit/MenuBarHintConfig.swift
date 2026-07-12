import AppKit
import SwiftUI

/// How a menu-bar app presents itself in the launch banner + "can't find it"
/// help. Everything app-specific — copy, icon, and full colour theme — lives
/// here so the UI stays generic and every app can brand it.
public struct MenuBarHintConfig {
    /// App name, e.g. "Umbra". Used in copy ("Umbra is now active").
    public var appName: String
    /// The app's icon (shown in the banner and the notch diagram).
    public var icon: NSImage
    /// What the user should look for, e.g. "Look for the sphere in your menu bar."
    public var lookForText: String
    /// Colour theme for the banner + help surfaces.
    public var theme: Theme
    /// Optional guaranteed entry point shown in the help dialog — so the app
    /// stays reachable even if the menu-bar icon never reappears.
    public var fallback: Fallback?

    /// All colours are provided by the app; sensible dark/light presets included.
    public struct Theme {
        public var background: Color      // banner + help surfaces
        public var primaryText: Color
        public var secondaryText: Color
        public var accent: Color          // fill of primary buttons / step badges
        public var onAccent: Color        // text drawn on `accent`
        public var border: Color

        public init(background: Color,
                    primaryText: Color,
                    secondaryText: Color,
                    accent: Color,
                    onAccent: Color,
                    border: Color) {
            self.background = background
            self.primaryText = primaryText
            self.secondaryText = secondaryText
            self.accent = accent
            self.onAccent = onAccent
            self.border = border
        }

        public static let dark = Theme(
            background: Color(white: 0.11),
            primaryText: .white,
            secondaryText: Color(white: 0.66),
            accent: .white,
            onAccent: .black,
            border: Color.white.opacity(0.14))

        public static let light = Theme(
            background: Color(white: 0.98),
            primaryText: .black,
            secondaryText: Color(white: 0.34),
            accent: .accentColor,
            onAccent: .white,
            border: Color.black.opacity(0.12))
    }

    public struct Fallback {
        public var label: String
        public var systemImage: String
        public var action: @MainActor () -> Void

        public init(label: String, systemImage: String = "gearshape.fill",
                    action: @escaping @MainActor () -> Void) {
            self.label = label
            self.systemImage = systemImage
            self.action = action
        }
    }

    public init(appName: String,
                icon: NSImage,
                lookForText: String,
                theme: Theme = .dark,
                fallback: Fallback? = nil) {
        self.appName = appName
        self.icon = icon
        self.lookForText = lookForText
        self.theme = theme
        self.fallback = fallback
    }
}
