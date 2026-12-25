import SwiftUI

struct SettingsView: View {
    @AppStorage("accent") var accent = 0
    @AppStorage("glass") var glass = false
    @AppStorage("mascots") var mascots = true
    @AppStorage("calm") var calm = false

    var body: some View {
        ScrollView {
            VStack(spacing: 12) {
                Text("Oblako").font(.largeTitle.bold())
                HStack(spacing: 12) {
                    tile("Персонажи", "face.smiling", $mascots)
                    tile("Спокойный режим", "moon", $calm)
                }
                VStack(alignment: .leading, spacing: 14) {
                    Text("Оформление").font(.title3.bold())
                    HStack {
                        ForEach(palette.indices, id: \.self) { i in
                            Circle().fill(palette[i]).frame(height: 36)
                                .overlay { if i == accent { Image(systemName: "checkmark").foregroundStyle(.white) } }
                                .onTapGesture { accent = i }
                        }
                    }
                    Picker("Стиль", selection: $glass) {
                        Text("Плоский").tag(false)
                        Text("Стекло").tag(true)
                    }.pickerStyle(.segmented)
                }
                .card(glass, palette[accent])
            }
            .padding()
            .padding(.bottom, 60)
        }
        .background(palette[accent].opacity(0.08))
    }

    func tile(_ title: String, _ icon: String, _ on: Binding<Bool>) -> some View {
        VStack(alignment: .leading) {
            Toggle(isOn: on) { Image(systemName: icon).font(.title) }
            Spacer()
            Text(title).bold()
        }
        .frame(height: 80)
        .card(glass, palette[accent])
    }
}

extension View {
    func card(_ glass: Bool, _ color: Color) -> some View {
        padding()
            .background(glass ? AnyShapeStyle(.ultraThinMaterial) : AnyShapeStyle(color.opacity(0.18)),
                        in: RoundedRectangle(cornerRadius: 24))
            .shadow(color: glass ? color.opacity(0.3) : .clear, radius: 8)
    }
}
