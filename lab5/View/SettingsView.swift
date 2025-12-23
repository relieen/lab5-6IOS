import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var settings: AppSettings
    
    let availableColors: [(name: String, color: Color)] = [
        ("Синій", .blue),
        ("Зелений", .green),
        ("Помаранчевий", .orange)
    ]

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Колір Акценту")) {
                    Picker("Акцентний колір", selection: $settings.themeColor) {
                        ForEach(availableColors, id: \.name) { item in
                            HStack {
                                Circle()
                                    .fill(item.color)
                                    .frame(width: 20, height: 20)
                                Text(item.name)
                            }
                            .tag(item.color)
                        }
                    }
                }
                Section(header: Text("Розмір Шрифту")) {
                    VStack(alignment: .leading) {
                        Text("Базовий розмір: \(settings.baseFontSize, specifier: "%.0f") pt")
                            .font(.system(size: CGFloat(settings.baseFontSize)))
                        
                        Slider(value: $settings.baseFontSize, in: 14...24, step: 1.0)
                        .accentColor(settings.themeColor)
                    }
                }
            }
            .navigationTitle("Налаштування Додатку")
        }
    }
}
