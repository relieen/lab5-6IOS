import SwiftUI

struct PokemonDetailView: View {

    @StateObject var viewModel: PokemonDetailViewModel
    @StateObject var imageLoader = ImageLoader()
    @EnvironmentObject var settings: AppSettings

    init(detailUrl: String) {
        _viewModel = StateObject(wrappedValue: PokemonDetailViewModel(detailUrl: detailUrl))
    }
    
    var body: some View {
        Group {
            if viewModel.isLoading {
                ProgressView("Завантаження деталей...")
            } else if let error = viewModel.errorMessage {
                Text("Помилка: \(error)")
                    .foregroundColor(.red)
            } else if let pokemon = viewModel.pokemon {
                ScrollView {
                    VStack(spacing: 20) {

                        ZStack {
                            if let image = imageLoader.image {
                                image
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 200, height: 200)
                            } else {

                                Image(systemName: "photo")
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 200, height: 200)
                                    .foregroundColor(.gray)
                            }
                        }
                        .frame(height: 250)
                        
                        Text(pokemon.name.capitalized)
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(settings.themeColor)
                        
                        Text("ID: #\(pokemon.id)")
                            .font(.system(size: CGFloat(settings.baseFontSize + 3)))
                            .foregroundColor(.gray)

                        VStack(alignment: .leading, spacing: 10) {
                            DetailRow(label: "Типи", value: pokemon.displayTypes)
                            DetailRow(label: "Вага", value: pokemon.displayWeight)
                            DetailRow(label: "Зріст", value: pokemon.displayHeight)
                        }
                        .padding(.horizontal)
                        
                        Spacer()
                    }
                    .padding()
                }
            } else {
                Text("Не вдалося завантажити дані покемона.")
            }
        }
        .onAppear {

            imageLoader.load(from: viewModel.displayImageURL)
        }
        .onDisappear {

            imageLoader.cancel()
        }
        .navigationTitle(viewModel.pokemon?.name.capitalized ?? "Деталі")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct DetailRow: View {
    let label: String
    let value: String
    @EnvironmentObject var settings: AppSettings
    
    var body: some View {
        HStack {
            Text(label + ":")
                .fontWeight(.medium)
                .font(.system(size: CGFloat(settings.baseFontSize)))
                .foregroundColor(settings.themeColor)
            Spacer()
            Text(value)
                .foregroundColor(.secondary)
                .font(.system(size: CGFloat(settings.baseFontSize)))
        }
    }
}
