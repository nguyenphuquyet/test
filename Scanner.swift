import SwiftUI
import UIKit

struct LogLine: Identifiable {
    let id = UUID()
    let text: String
    var color: Color = Jx.success
    var fill: Color = .clear
}

/// Hiệu ứng trang trí thuần tuý: chỉ in số ngẫu nhiên, không đọc hay ghi gì trên máy.
@MainActor
final class Scanner: ObservableObject {
    @Published var lines: [LogLine] = []
    @Published var progress = 0.0
    @Published var running = false
    @Published var finished = false
    @Published var glitch: CGFloat = 0

    /// Đổi số này để chạy lâu hoặc nhanh hơn (giây).
    private let duration: TimeInterval = 60

    func run() async {
        guard !running else { return }
        running = true
        finished = false
        lines = []
        progress = 0

        let start = Date()
        while progress < 1 {
            let roll = Int.random(in: 0..<100)
            if roll < 3 {
                // Banner lớn kèm giật màn hình
                let color = [Jx.danger, Jx.brand, Jx.warning].randomElement()!
                lines.append(LogLine(text: "▓▒░ \(Self.junk(18)) ░▒▓", color: .white, fill: color))
                for x: CGFloat in [9, -7, 5, -3, 0] {
                    glitch = x
                    try? await Task.sleep(for: .milliseconds(40))
                }
            } else if roll < 10 {
                // Đợt dump hex tuôn nhanh
                let color = [Jx.success, Color.cyan, Color.pink].randomElement()!
                for row in 0..<8 {
                    let bytes = (0..<12).map { _ in String(format: "%02X", Int.random(in: 0...255)) }
                    lines.append(LogLine(text: String(format: "%04X│ ", row * 16) + bytes.joined(separator: " "), color: color))
                    try? await Task.sleep(for: .milliseconds(12))
                }
            } else {
                lines.append(Self.randomLine())
                try? await Task.sleep(for: .milliseconds(Int.random(in: 10...90)))
            }
            if lines.count > 300 { lines.removeFirst(100) }
            progress = min(1, Date().timeIntervalSince(start) / duration)
        }
        glitch = 0

        running = false
        finished = true
        UINotificationFeedbackGenerator().notificationOccurred(.success)
    }

    /// Ký tự ngẫu nhiên khó đọc, không mang nghĩa gì.
    private static let glyphs = Array("ｱｲｳｴｵｶｷｸｹｺﾊﾋﾌﾍﾎ0123456789ABCDEF#$%&@§¥Ξ∆Σλπφψ<>[]{}/\\|=+*^~:;_░▒▓█")

    private static func junk(_ count: Int) -> String {
        String((0..<count).map { _ in glyphs.randomElement()! })
    }

    private static func randomLine() -> LogLine {
        let text = [
            "0x\(String(format: "%08X", UInt32.random(in: .min ... .max))) :: \(junk(28))",
            "\(junk(6))//\(junk(10))->\(junk(14))",
            "[\(junk(4))] \(junk(32))",
            junk(42),
        ].randomElement()!
        let color = [Jx.success, Jx.success, Jx.success, .cyan, .white, Jx.warning].randomElement()!
        return LogLine(text: text, color: color)
    }
}
