import SwiftUI
import Combine
enum SettingsKeys {
    static let themeColor = "themeColorKey"
    static let fontSize = "fontSizeKey"
}

class AppSettings: ObservableObject {
    @Published var themeColor: Color = .blue {
        didSet {
            UserDefaults.standard.set(themeColor.description, forKey: SettingsKeys.themeColor)
        }
    }
    
    @Published var baseFontSize: Double = 17.0 {
        didSet {
            UserDefaults.standard.set(baseFontSize, forKey: SettingsKeys.fontSize)
        }
    }
    
    init() {
        loadSettings()
    }
    
    private func loadSettings() {
        if let savedColorName = UserDefaults.standard.string(forKey: SettingsKeys.themeColor) {
            self.themeColor = AppSettings.color(from: savedColorName)
        }

        let savedFontSize = UserDefaults.standard.double(forKey: SettingsKeys.fontSize)
        if savedFontSize != 0 {
            self.baseFontSize = savedFontSize
        }
    }

    private static func color(from name: String) -> Color {
        switch name {
        case "red": return .red
        case "green": return .green
        case "orange": return .orange
        default: return .blue
        }
    }
}
