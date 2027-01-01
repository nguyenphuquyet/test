import SwiftUI

/// Mưa ký tự chạy nền.
struct MatrixRain: View {
    private let glyphs = Array("01ABCDEF九霄<>/$#")

    var body: some View {
        TimelineView(.animation(minimumInterval: 1 / 15)) { timeline in
            Canvas { context, size in
                let t = timeline.date.timeIntervalSinceReferenceDate
                let cell: CGFloat = 14
                for column in 0..<Int(size.width / cell) {
                    let speed = Double(4 + (column * 7) % 9)
                    let head = (t * speed + Double(column * 13)).truncatingRemainder(dividingBy: Double(size.height / cell) + 10)
                    for i in 0..<10 {
                        let row = Int(head) - i
                        guard row >= 0 else { continue }
                        let glyph = glyphs[(column * 31 + row * 17 + Int(t * 3)) % glyphs.count]
                        let color = (i == 0 ? Color.white : column % 3 == 0 ? Jx.brand : Jx.success)
                        context.draw(
                            Text(String(glyph)).font(.system(size: 12, design: .monospaced))
                                .foregroundColor(color.opacity(1 - Double(i) / 10)),
                            at: CGPoint(x: CGFloat(column) * cell + 7, y: CGFloat(row) * cell))
                    }
                }
            }
        }
        .accessibilityHidden(true)
    }
}

struct Scanlines: View {
    var body: some View {
        Canvas { context, size in
            for y in stride(from: 0, to: size.height, by: 4) {
                context.fill(Path(CGRect(x: 0, y: y, width: size.width, height: 1)),
                             with: .color(.white.opacity(0.04)))
            }
        }
        .allowsHitTesting(false)
    }
}
