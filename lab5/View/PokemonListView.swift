import SwiftUI

struct PokemonListView: View {
    @StateObject var viewModel = PokemonListViewModel()
    @EnvironmentObject var settings: AppSettings
    var body: some View {
        NavigationView {
            List {
                if viewModel.isLoading {
                    ProgressView("Завантаження Покемонів...")
                        .padding()
                } else if let error = viewModel.errorMessage {
                    VStack {
                        Text("Помилка завантаження:")
                        Text(error)
                            .foregroundColor(.red)
                        Button("Спробувати знову") {
                            viewModel.fetchPokemonData()
                        }
                    }
                    .padding()
                } else {
                    ForEach(viewModel.pokemonItems) { item in
                        NavigationLink(destination: PokemonDetailView(detailUrl: item.url)) {
                            Text(item.name.capitalized)
                                .font(.system(size: CGFloat(settings.baseFontSize)))
                                                                .foregroundColor(settings.themeColor)                        }
                    }
                }
            }
            .navigationTitle("Pokedex")
            .toolbar {
                NavigationLink(destination: SettingsView()) {
                    Image(systemName: "gear")
                }

                .accentColor(settings.themeColor)
            }
            .accentColor(settings.themeColor)
        }
    }
}
