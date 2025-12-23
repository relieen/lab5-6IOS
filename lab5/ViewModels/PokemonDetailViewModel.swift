import Foundation
import Combine

class PokemonDetailViewModel: ObservableObject {
    @Published var pokemon: PokemonDetail?
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    private let apiService = PokemonAPIService()
    private let detailUrl: String
    
    init(detailUrl: String) {
        self.detailUrl = detailUrl
        fetchPokemonDetails()
    }
    
    // MARK: - Fetching Logic
    
    func fetchPokemonDetails() {
        isLoading = true
        errorMessage = nil
        
        apiService.fetchPokemonDetail(url: detailUrl) { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false
                switch result {
                case .success(let details):
                    self?.pokemon = details
                case .failure(let error):
                    self?.errorMessage = error.localizedDescription
                }
            }
        }
            }

    var displayImageURL: URL? {
        guard let urlString = pokemon?.sprites.frontDefault else { return nil }
        return URL(string: urlString)
    }
}
