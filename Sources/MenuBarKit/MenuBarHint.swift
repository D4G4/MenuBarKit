import AppKit
import SwiftUI

/// Reusable "help users find your menu-bar app" flow.
///
/// Drop-in for any macOS menu-bar (`LSUIElement`) app:
///
/// ```swift
/// MenuBarHint.showLaunchBanner(
///     MenuBarHintConfig(appName: "Umbra",
///                       icon: NSImage(named: "AppIcon") ?? NSImage(),
///                       lookForText: "Look for the sphere in your menu bar.",
///                       accent: .white, onAccent: .black))
/// ```
///
/// Shows a small top-right banner confirming the app is running; its
/// "Can't find it" button opens a help dialog (notch/overflow explainer +
/// recovery steps + your optional fallback entry point).
@MainActor
public enum MenuBarHint {
    private static var banner: LaunchHintWindowController?
    private static var help: MenuBarHelpWindowController?

    /// Show the top-right launch banner. Call on launch, or once onboarding ends.
    public static func showLaunchBanner(_ config: MenuBarHintConfig) {
        let controller = LaunchHintWindowController()
        banner = controller
        controller.show(config: config, onCantFind: { showHelp(config) })
    }

    /// Open the "Where's the icon?" help dialog directly.
    public static func showHelp(_ config: MenuBarHintConfig) {
        if help == nil { help = MenuBarHelpWindowController() }
        help?.show(config: config)
    }
}

// MARK: - Launch banner window (top-right, borderless, non-activating)

@MainActor
final class LaunchHintWindowController {
    private var window: NSWindow?

    func show(config: MenuBarHintConfig, onCantFind: @escaping () -> Void) {
        guard let screen = NSScreen.main else { return }
        let size = NSSize(width: 320, height: 128)
        let visible = screen.visibleFrame
        let origin = NSPoint(x: visible.maxX - size.width - 20,
                             y: visible.maxY - size.height - 12)

        let view = LaunchHintView(
            config: config,
            onFound: { [weak self] in self?.dismiss() },
            onCantFind: { [weak self] in self?.dismiss(); onCantFind() })

        let panel = NSPanel(contentRect: NSRect(origin: origin, size: size),
                            styleMask: [.borderless, .nonactivatingPanel],
                            backing: .buffered, defer: false)
        panel.isReleasedWhenClosed = false
        panel.isOpaque = false
        panel.backgroundColor = .clear
        panel.hasShadow = false
        panel.level = .floating
        panel.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]
        panel.contentView = NSHostingView(rootView: view)
        panel.alphaValue = 0
        panel.orderFrontRegardless()
        NSAnimationContext.runAnimationGroup { $0.duration = 0.35; panel.animator().alphaValue = 1 }
        window = panel
    }

    private func dismiss() {
        guard let window else { return }
        NSAnimationContext.runAnimationGroup({ $0.duration = 0.28; window.animator().alphaValue = 0 },
                                             completionHandler: { [weak self] in
            MainActor.assumeIsolated { window.orderOut(nil); self?.window = nil }
        })
    }
}

// MARK: - Help window ("Where's the icon?")

@MainActor
final class MenuBarHelpWindowController {
    private var window: NSWindow?

    func show(config: MenuBarHintConfig) {
        if let window, window.isVisible {
            NSApp.activate(ignoringOtherApps: true)
            window.makeKeyAndOrderFront(nil)
            return
        }
        let controller = NSHostingController(
            rootView: MenuBarHelpView(config: config, onClose: { [weak self] in self?.dismiss() }))
        let window = NSWindow(contentViewController: controller)
        window.styleMask = [.titled, .closable, .fullSizeContentView]
        window.title = "Find \(config.appName)"
        window.titlebarAppearsTransparent = true
        window.isReleasedWhenClosed = false
        window.level = .floating
        NSApp.activate(ignoringOtherApps: true)
        window.center()
        window.makeKeyAndOrderFront(nil)
        window.orderFrontRegardless()
        self.window = window
    }

    private func dismiss() { window?.orderOut(nil) }
}
