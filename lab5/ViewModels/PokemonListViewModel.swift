
import Foundation
import Combine 

class PokemonListViewModel: ObservableObject {
    
    // MARK: - Published Properties (UI State)
    
    @Published var pokemonItems: [PokemonListItem] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    // MARK: - Dependencies
    
    private let apiService = PokemonAPIService()
    
    // MARK: - Initialization
    
    init() {
        fetchPokemonData()
    }
    
    // MARK: - Core Logic (Cache First Strategy)
    
    func fetchPokemonData() {
        isLoading = true
        errorMessage = nil
        apiService.loadListFromCache { [weak self] (result: Result<PokemonListResponse, FileError>) in
            DispatchQueue.main.async {

                switch result {
                case .success(let cachedResponse):
                    self?.pokemonItems = cachedResponse.results
                    self?.isLoading = false
                    print("Використано кешовані дані.")
                    
                case .failure(.fileNotFound):
                    self?.fetchFromNetwork()
                    
                case .failure(let error):
                    print("Помилка завантаження кешу: \(error.localizedDescription)")
                    self?.errorMessage = "Помилка кешу, спроба мережевого запиту."
                    self?.fetchFromNetwork()
                }
            }
        }
    }
    
    // MARK: - Network Fetch
    
    private func fetchFromNetwork() {
        self.isLoading = true
        
        apiService.fetchPokemonList { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false
                
                switch result {
                case .success(let response):
                    self?.pokemonItems = response.results

                    do {
                        try self?.apiService.saveListToCache(list: response)
                    } catch {
                        print("Помилка при збереженні у кеш: \(error)")
                    }
                case .failure(let error):
                    self?.errorMessage = error.localizedDescription
                }
            }
        }
    }
}
