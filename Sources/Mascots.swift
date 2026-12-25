import SwiftUI

struct Mascots: View {
    @AppStorage("mascots") var enabled = true
    @AppStorage("calm") var calm = false

    var body: some View {
        if enabled {
            GeometryReader { geo in
                TimelineView(.animation(paused: calm)) { context in
                    let t = context.date.timeIntervalSinceReferenceDate
                    ForEach(0..<3, id: \.self) { i in
                        let phase = t * (0.25 + Double(i) * 0.08) + Double(i) * 2
                        Cloudlet()
                            .position(x: 30 + (geo.size.width - 60) * (sin(phase) + 1) / 2,
                                      y: 25 + abs(sin(t * 6 + Double(i))) * -6)
                    }
                }
            }
            .frame(height: 40)
            .allowsHitTesting(false)
        }
    }
}

struct Cloudlet: View {
    var body: some View {
        ZStack {
            Image(systemName: "cloud.fill").font(.system(size: 34)).foregroundStyle(.cyan)
            HStack(spacing: 6) {
                Circle().frame(width: 4)
                Circle().frame(width: 4)
            }.offset(y: 3)
        }
    }
}
