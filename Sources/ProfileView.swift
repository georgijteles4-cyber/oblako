import SwiftUI

struct ProfileView: View {
    @AppStorage("accent") var accent = 0
    @AppStorage("nick") var nick = "Мой ник"
    @AppStorage("bio") var bio = "Расскажите о себе"
    @State private var editing = false

    var body: some View {
        ScrollView {
            VStack(spacing: 14) {
                LinearGradient(colors: [palette[accent], .white], startPoint: .top, endPoint: .bottom)
                    .frame(height: 140)
                Image(systemName: "person.crop.circle.fill")
                    .font(.system(size: 90)).foregroundStyle(palette[accent]).padding(.top, -60)
                Text(nick).font(.title.bold())
                    .foregroundStyle(LinearGradient(colors: [palette[accent], .cyan], startPoint: .leading, endPoint: .trailing))
                Text(bio).foregroundStyle(.secondary)
                Button("Изменить") { editing = true }.buttonStyle(.borderedProminent)
                LazyVGrid(columns: Array(repeating: GridItem(spacing: 2), count: 3), spacing: 2) {
                    ForEach(0..<9, id: \.self) { i in
                        Rectangle().fill(palette[(accent + i) % palette.count].gradient)
                            .aspectRatio(0.75, contentMode: .fit)
                            .overlay(Image(systemName: "play.fill").foregroundStyle(.white))
                    }
                }
            }
        }
        .ignoresSafeArea(edges: .top)
        .sheet(isPresented: $editing) {
            Form {
                TextField("Ник", text: $nick)
                TextField("О себе", text: $bio)
                Button("Готово") { editing = false }
            }
        }
    }
}
