import SwiftUI

/// "Where's the icon?" help: explains how menu-bar icons hide behind the notch /
/// overflow, how to recover them, and offers the app's fallback entry point.
/// Themed via `config.theme`.
struct MenuBarHelpView: View {
    let config: MenuBarHintConfig
    var onClose: () -> Void

    private var t: MenuBarHintConfig.Theme { config.theme }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            ScrollView {
                VStack(alignment: .leading, spacing: 22) {
                    header
                    NotchDiagram(icon: config.icon)
                        .frame(height: 92).frame(maxWidth: .infinity)
                    section("Why this happens",
                            "macOS lays out menu-bar icons from the right edge, going left. On Macs with a notch — or when you have a lot of menu-bar apps — the icons that don't fit get pushed under the notch and become invisible. \(config.appName)'s icon is there; you just can't see it.")
                    recovery
                    if let fallback = config.fallback { fallbackSection(fallback) }
                }
                .padding(28)
            }

            Divider()

            HStack {
                Spacer()
                Button(action: onClose) {
                    Text("Got it").font(.system(size: 13, weight: .semibold))
                        .foregroundStyle(t.onAccent)
                        .padding(.horizontal, 18).padding(.vertical, 7)
                        .background(RoundedRectangle(cornerRadius: 8, style: .continuous).fill(t.accent))
                }
                .buttonStyle(.plain)
                .keyboardShortcut(.defaultAction)
            }
            .padding(.horizontal, 28).padding(.vertical, 14)
        }
        .frame(width: 540, height: 600)
        .background(t.background)
        .foregroundStyle(t.primaryText)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Where's the \(config.appName) icon?")
                .font(.system(size: 22, weight: .bold))
                .foregroundStyle(t.primaryText)
            Text("It's running — it may just be hidden in your menu bar.")
                .font(.system(size: 13)).foregroundStyle(t.secondaryText)
        }
    }

    private func section(_ title: String, _ body: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title).font(.system(size: 14, weight: .semibold)).foregroundStyle(t.primaryText)
            Text(body).font(.system(size: 13)).foregroundStyle(t.secondaryText)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private var recovery: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("How to bring it back").font(.system(size: 14, weight: .semibold)).foregroundStyle(t.primaryText)
            step(1, "Hold ⌘ (Command) and drag the \(config.appName) icon to the right of the notch — if your menu bar has room there.")
            step(2, "If the menu bar is full, quit a few other menu-bar apps to free space, or install a free menu-bar manager like Ice (icemenubar.app) to reveal hidden icons.")
        }
    }

    private func step(_ n: Int, _ text: String) -> some View {
        HStack(alignment: .top, spacing: 10) {
            Text("\(n)").font(.system(size: 12, weight: .bold)).foregroundStyle(t.onAccent)
                .frame(width: 22, height: 22).background(Circle().fill(t.accent))
            Text(text).font(.system(size: 13)).foregroundStyle(t.secondaryText)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private func fallbackSection(_ fallback: MenuBarHintConfig.Fallback) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("In the meantime").font(.system(size: 14, weight: .semibold)).foregroundStyle(t.primaryText)
            Text("\(config.appName) keeps running regardless — and you can reach it right here.")
                .font(.system(size: 13)).foregroundStyle(t.secondaryText)
                .fixedSize(horizontal: false, vertical: true)
            Button(action: fallback.action) {
                HStack(spacing: 8) {
                    Image(systemName: fallback.systemImage)
                    Text(fallback.label)
                }
                .font(.system(size: 13, weight: .semibold))
                .foregroundStyle(t.primaryText)
                .padding(.horizontal, 16).padding(.vertical, 8)
                .background(RoundedRectangle(cornerRadius: 8, style: .continuous)
                    .strokeBorder(t.primaryText.opacity(0.3), lineWidth: 1))
            }
            .buttonStyle(.plain)
        }
    }
}

/// Stylized menu bar showing the app's icon being clipped behind the notch.
private struct NotchDiagram: View {
    let icon: NSImage

    var body: some View {
        GeometryReader { geo in
            let barHeight: CGFloat = 38
            let notchWidth: CGFloat = 120
            let notchHeight: CGFloat = 26
            let centerX = geo.size.width / 2

            ZStack(alignment: .top) {
                RoundedRectangle(cornerRadius: 9, style: .continuous)
                    .fill(Color.black.opacity(0.88)).frame(height: barHeight)

                HStack(spacing: 14) {
                    Spacer()
                    Image(systemName: "wifi")
                    Image(systemName: "battery.75")
                    Text("9:41").font(.system(size: 12, weight: .medium))
                }
                .font(.system(size: 13)).foregroundStyle(.white.opacity(0.9))
                .padding(.horizontal, 14).frame(height: barHeight)

                Image(nsImage: icon)
                    .resizable().interpolation(.high).aspectRatio(contentMode: .fit)
                    .frame(width: 22, height: 22)
                    .clipShape(RoundedRectangle(cornerRadius: 5, style: .continuous))
                    .opacity(0.5)
                    .position(x: centerX - notchWidth / 2 - 4, y: barHeight / 2)

                Image(systemName: "app.dashed").font(.system(size: 16))
                    .foregroundStyle(.white.opacity(0.4))
                    .position(x: centerX - notchWidth / 2 - 34, y: barHeight / 2)

                Rectangle().fill(Color.black).frame(width: notchWidth, height: notchHeight)
                    .clipShape(.rect(bottomLeadingRadius: 12, bottomTrailingRadius: 12))
                    .position(x: centerX, y: notchHeight / 2)
            }
        }
    }
}
