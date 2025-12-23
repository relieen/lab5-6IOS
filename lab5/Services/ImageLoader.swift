import SwiftUI
import Combine

class ImageLoader: ObservableObject {
    @Published var image: Image?
    private var cancellable: AnyCancellable?
    
    func load(from url: URL?) {
        guard let url = url else { return }
        
        cancellable = URLSession.shared.dataTaskPublisher(for: url)
            .map { UIImage(data: $0.data) }
            .replaceError(with: nil)
            .receive(on: DispatchQueue.main)
            .sink { [weak self] uiImage in
                if let uiImage = uiImage {
                    self?.image = Image(uiImage: uiImage) 
                }
            }
    }
    
    func cancel() {
        cancellable?.cancel()
    }
}
