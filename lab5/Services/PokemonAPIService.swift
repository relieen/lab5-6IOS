import Foundation

class PokemonAPIService {
    private let baseURL = "https://pokeapi.co/api/v2/pokemon/"
    private func executeTask<T: Decodable>(with url: URL, completion: @escaping (Result<T, APIError>) -> Void) {

        URLSession.shared.dataTask(with: url) { data, response, error in
            
            if let error = error {
                completion(.failure(.networkError(error)))
                return
            }
            
            guard let httpResponse = response as? HTTPURLResponse,
                  (200...299).contains(httpResponse.statusCode) else {
                let statusCode = (response as? HTTPURLResponse)?.statusCode ?? -1
                completion(.failure(.invalidResponse(statusCode)))
                return
            }
            
            guard let data = data else {
                completion(.failure(.noData))
                return
            }
            

            do {
                let decodedResponse = try JSONDecoder().decode(T.self, from: data)
                completion(.success(decodedResponse))
            } catch {
                completion(.failure(.decodingError(error)))
            }
            
        }.resume()
    }
    
    // MARK: - Public API Methods

    func fetchPokemonList(limit: Int = 50, completion: @escaping (Result<PokemonListResponse, APIError>) -> Void) {
        guard let url = URL(string: "\(baseURL)?limit=\(limit)") else {
            completion(.failure(.invalidURL))
            return
        }
        executeTask(with: url, completion: completion)
    }

    func fetchPokemonDetail(url: String, completion: @escaping (Result<PokemonDetail, APIError>) -> Void) {
            guard let detailURL = URL(string: url) else {
                completion(.failure(.invalidURL))
                return
            }

            executeTask(with: detailURL, completion: completion)
        }
    }
extension PokemonAPIService {
    private static let cacheFileName = "pokemon_list_cache.json"

    // Метод для отримання шляху до файлу в Documents
    private func getFileURL() -> URL? {
        guard let documentsDirectory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else {
            return nil
        }
        return documentsDirectory.appendingPathComponent(PokemonAPIService.cacheFileName)
    }

    func saveListToCache(list: PokemonListResponse) throws {
        guard let fileURL = getFileURL() else {
            throw FileError.fileNotFound
        }
        
        do {
            let encoder = JSONEncoder()
            let data = try encoder.encode(list)
            try data.write(to: fileURL)
            print("Список покемонів успішно збережено у кеш.")
        } catch let encodingError {
            throw FileError.saveFailed(encodingError)
        }
    }

    // Завантаження даних
    func loadListFromCache(completion: @escaping (Result<PokemonListResponse, FileError>) -> Void) {
        guard let fileURL = getFileURL() else {
            completion(.failure(.fileNotFound))
            return
        }
        
        guard FileManager.default.fileExists(atPath: fileURL.path) else {
            completion(.failure(.fileNotFound))
            return
        }
        
        do {
            let data = try Data(contentsOf: fileURL)
            let decoder = JSONDecoder()
            let list = try decoder.decode(PokemonListResponse.self, from: data)
            
            completion(.success(list))
        } catch let decodingError as DecodingError {
            print("Decoding Failed: \(decodingError)")
            completion(.failure(.decodingFailed))
        } catch let fileSystemError {
            completion(.failure(.loadFailed(fileSystemError)))
        }
    }
}
