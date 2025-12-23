
enum FileError: Error {
    case fileNotFound
    case encodingFailed
    case decodingFailed
    case saveFailed(Error)
    case loadFailed(Error)
    
}
