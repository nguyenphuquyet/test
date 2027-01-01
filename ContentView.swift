import SwiftUI

struct ContentView: View {
    @StateObject private var scanner = Scanner()
    @State private var showSuccess = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        ZStack {
            Jx.panel.ignoresSafeArea()
            if !reduceMotion { MatrixRain().opacity(0.18).ignoresSafeArea() }

            VStack(spacing: 12) {
                Text("九霄 JiuXiao Terminal")
                    .font(.system(size: 30, weight: .semibold))
                    .foregroundStyle(Jx.textPrimary)
                    .frame(maxWidth: .infinity, alignment: .leading)

                terminal

                ProgressView(value: scanner.progress).tint(Jx.brand)

                if scanner.finished {
                    JxCard {
                        Label("Chạy hiệu ứng thành công", systemImage: "checkmark.circle.fill")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundStyle(Jx.success)
                        Text("Hiệu ứng trang trí, không thay đổi gì trên máy.")
                            .font(.system(size: 12))
                            .foregroundStyle(Jx.textSecondary)
                    }
                    .transition(.move(edge: .bottom).combined(with: .opacity))
                }

                Button(scanner.running ? "Đang chạy…" : "Bắt đầu") {
                    Task { await scanner.run() }
                }
                .buttonStyle(JxButtonStyle())
                .disabled(scanner.running)

                Text("© 2027 Phát triển bởi Nguyễn Phú Quyết")
                    .font(.system(size: 12))
                    .foregroundStyle(Jx.textSecondary)
            }
            .padding(16)
            .onChange(of: scanner.finished) { _, done in showSuccess = done }
            .alert("THÀNH CÔNG ✅", isPresented: $showSuccess) {
                Button("OK", role: .cancel) {}
            } message: {
                Text("Chạy hiệu ứng thành công.")
            }
            .animation(.easeOut(duration: 0.22), value: scanner.finished)
        }
    }

    private var terminal: some View {
        ScrollViewReader { proxy in
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 4) {
                    ForEach(scanner.lines) { line in
                        Text(line.text)
                            .foregroundStyle(line.color)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(line.fill)
                            .shadow(color: line.color.opacity(0.8), radius: 4)
                            .id(line.id)
                    }
                    TimelineView(.periodic(from: .now, by: 0.5)) { tl in
                        Text("█")
                            .foregroundStyle(Jx.success)
                            .opacity(Int(tl.date.timeIntervalSinceReferenceDate * 2) % 2 == 0 ? 1 : 0)
                    }
                    .id("cursor")
                }
                .font(.system(size: 10, weight: .medium, design: .monospaced))
                .lineLimit(1)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(16)
            }
            .onChange(of: scanner.lines.last?.id) { proxy.scrollTo("cursor", anchor: .bottom) }
        }
        .background(.black.opacity(0.75))
        .offset(x: reduceMotion ? 0 : scanner.glitch)
        .overlay(Scanlines())
        .clipShape(RoundedRectangle(cornerRadius: Jx.radiusCard, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: Jx.radiusCard, style: .continuous).stroke(Jx.brand.opacity(0.5)))
    }
}
