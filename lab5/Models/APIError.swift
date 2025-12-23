import Foundation

enum APIError: Error {
    case invalidURL
    case noData
    case decodingError(Error)
    case networkError(Error)
    case invalidResponse(Int)

    var localizedDescription: String {
        switch self {
        case .invalidURL:
            return "Помилка формування URL-адреси. Зверніться до розробника."
        case .noData:
            return "Не отримано даних від сервера."
        case .decodingError(let error):
            return "Помилка обробки даних сервера. Спробуйте пізніше. Деталі: \(error.localizedDescription)"
        case .networkError(let error):
            return "Помилка мережевого з'єднання: \(error.localizedDescription)"
        case .invalidResponse(let code):
            return "Сервер повернув помилку зі статусом: \(code)."
        }
    }
}
