import AppKit
import SwiftUI

/// How a menu-bar app presents itself in the launch banner + "can't find it"
/// help. Everything app-specific lives here so the UI can stay generic.
public struct MenuBarHintConfig {
    /// App name, e.g. "Umbra". Used in copy ("Umbra is now active").
    public var appName: String
    /// The app's icon (shown in the banner and the notch diagram).
    public var icon: NSImage
    /// What the user should look for, e.g. "Look for the sphere in your menu bar."
    public var lookForText: String
    /// Fill colour of primary buttons.
    public var accent: Color
    /// Text/label colour drawn on top of `accent`.
    public var onAccent: Color
    /// Optional guaranteed entry point shown in the help dialog — so the app
    /// stays reachable even if the menu-bar icon never reappears.
    public var fallback: Fallback?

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
                accent: Color = .accentColor,
                onAccent: Color = .white,
                fallback: Fallback? = nil) {
        self.appName = appName
        self.icon = icon
        self.lookForText = lookForText
        self.accent = accent
        self.onAccent = onAccent
        self.fallback = fallback
    }
}
