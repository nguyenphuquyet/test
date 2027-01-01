import SwiftUI

extension Color {
    init(hex: UInt32) {
        self.init(red: Double((hex >> 16) & 0xFF) / 255,
                  green: Double((hex >> 8) & 0xFF) / 255,
                  blue: Double(hex & 0xFF) / 255)
    }
}

/// Lấy từ JiuXiaoTokens.qml và tokens::harmony (chế độ tối).
enum Jx {
    static let brand = Color(hex: 0x0A59F7)
    static let success = Color(hex: 0x64BB5C)
    static let warning = Color(hex: 0xED6F21)
    static let danger = Color(hex: 0xE84026)
    static let panel = Color(hex: 0x202224)
    static let textPrimary = Color.white.opacity(0.9)
    static let textSecondary = Color.white.opacity(0.6)
    static let cardFill = Color.white.opacity(0.08)
    static let controlFill = Color.white.opacity(0.1)
    static let track = Color.white.opacity(0.15)
    static let radiusCard: CGFloat = 20
    static let pressedScale: CGFloat = 0.95
}

struct JxCard<Content: View>: View {
    @ViewBuilder var content: Content
    var body: some View {
        VStack(alignment: .leading, spacing: 8) { content }
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Jx.cardFill, in: RoundedRectangle(cornerRadius: Jx.radiusCard, style: .continuous))
    }
}

struct JxButtonStyle: ButtonStyle {
    @Environment(\.isEnabled) private var isEnabled
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 16, weight: .semibold))
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity, minHeight: 48)
            .background(Jx.brand, in: Capsule())
            .opacity(isEnabled ? 1 : 0.4)
            .scaleEffect(configuration.isPressed ? Jx.pressedScale : 1)
            .animation(.easeOut(duration: 0.09), value: configuration.isPressed)
    }
}
