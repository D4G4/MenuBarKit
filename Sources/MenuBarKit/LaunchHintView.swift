import SwiftUI

/// Top-right launch banner: "<App> is now active" + a pulsing arrow toward the
/// menu bar, with "Can't find it" / "Got it".
struct LaunchHintView: View {
    let config: MenuBarHintConfig
    var onFound: () -> Void
    var onCantFind: () -> Void

    @State private var pulse = false

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 13) {
                Image(nsImage: config.icon)
                    .resizable().frame(width: 40, height: 40)
                    .clipShape(RoundedRectangle(cornerRadius: 9, style: .continuous))
                    .shadow(color: .black.opacity(0.35), radius: 4, y: 2)

                VStack(alignment: .leading, spacing: 2) {
                    Text("\(config.appName) is now active")
                        .font(.system(size: 14, weight: .bold))
                    Text(config.lookForText)
                        .font(.system(size: 11, weight: .medium))
                        .foregroundStyle(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }

                Spacer(minLength: 6)

                Image(systemName: "arrow.up.left")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(.primary.opacity(0.8))
                    .offset(x: pulse ? -3 : 0, y: pulse ? -3 : 0)
                    .animation(.easeInOut(duration: 0.9).repeatForever(autoreverses: true), value: pulse)
            }

            HStack(spacing: 8) {
                Button(action: onCantFind) {
                    Text("Can't find it")
                        .font(.system(size: 12, weight: .semibold))
                        .frame(maxWidth: .infinity).padding(.vertical, 7)
                        .background(RoundedRectangle(cornerRadius: 8, style: .continuous)
                            .strokeBorder(.primary.opacity(0.28), lineWidth: 1))
                }
                .buttonStyle(.plain)

                Button(action: onFound) {
                    Text("Got it")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundStyle(config.onAccent)
                        .frame(maxWidth: .infinity).padding(.vertical, 7)
                        .background(RoundedRectangle(cornerRadius: 8, style: .continuous).fill(config.accent))
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal, 16).padding(.vertical, 14)
        .frame(width: 320)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 14, style: .continuous).strokeBorder(.primary.opacity(0.12)))
        .shadow(color: .black.opacity(0.35), radius: 18, y: 8)
        .onAppear { pulse = true }
    }
}
