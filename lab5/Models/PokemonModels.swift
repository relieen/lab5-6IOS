
import Foundation

// MARK: - Моделі для Списку Покемонів

struct PokemonListResponse: Codable {
    let count: Int
    let next: String?
    let previous: String?
    let results: [PokemonListItem]
}

struct PokemonListItem: Codable, Identifiable {
    let name: String
    let url: String
    var id: String { name }
}

// MARK: - Моделі для Детальної Інформації про Покемона


struct PokemonDetail: Codable {
    let id: Int
    let name: String
    let height: Int
    let weight: Int
    let sprites: PokemonSprites
    let types: [PokemonTypeWrapper]
    
    var displayWeight: String {
        return String(format: "%.1f kg", Double(weight) / 10.0)
    }
    
    var displayHeight: String {
        return String(format: "%.1f m", Double(height) / 10.0)
    }
    
    var displayTypes: String {
        return types.map { $0.type.name.capitalized }.joined(separator: ", ")
    }
}

struct PokemonSprites: Codable {
    let frontDefault: String?
    
    enum CodingKeys: String, CodingKey {
        case frontDefault = "front_default"
    }
}

struct PokemonTypeWrapper: Codable {
    let type: PokemonType
}

struct PokemonType: Codable {
    let name: String
}
