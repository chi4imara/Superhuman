import SwiftUI

struct SuperhumanListView: View {
    @Environment(ModelData.self) var modelData
    @State private var showFavoritesOnly = false
    
    var categories: String
    
    var filteredHumans: [Human] {
        modelData.superhuman.filter { human in
            (human.category == categories) &&
            (!showFavoritesOnly || human.isFavorite)
        }
    }
    
    private func humanIndex(for human: Human) -> Int {
        modelData.superhuman.firstIndex(where: { $0.id == human.id }) ?? 0
    }
    
    var body: some View {
        @Bindable var modelData = modelData
        
        NavigationStack {
            ScrollView {
                VStack {
                    categoriesView
                    if showFavoritesOnly && filteredHumans.isEmpty {
                        noData
                    } else {
                        superhuman
                    }
                }
                .padding(.top, 24)
            }
            .scrollDisabled(showFavoritesOnly && filteredHumans.isEmpty ? true : false)
            .scrollIndicators(.hidden)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    favoriteButton
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(.black)
            .toolbarBackground(Color.black, for: .navigationBar)
        }
    }
    
    private var noData: some View {
        VStack(spacing: 20) {
            Image(systemName: "star.slash")
                .font(.system(size: 60))
                .foregroundColor(.white.opacity(0.5))
            
            Text("No favorites yet")
                .foregroundColor(.white)
                .font(.system(size: 22, weight: .semibold))
            
            Text("Add characters to favorites by tapping the star icon")
                .foregroundColor(.white.opacity(0.7))
                .font(.system(size: 16))
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
        }
        .padding(.top, 100)
        .frame(maxWidth: .infinity)
    }
    
    var superhuman: some View {
        @Bindable var modelData = modelData
        
        return ForEach(filteredHumans) { human in
            NavigationLink {
                SuperhumanDetailView(human: $modelData.superhuman[humanIndex(for: human)])
            } label: {
                CardView(human: $modelData.superhuman[humanIndex(for: human)])
                    .cornerRadius(24)
                    .padding(.horizontal, 16)
                    .padding(.bottom, 16)
            }
        }
    }
    
    private var categoriesView: some View {
        HStack {
            Text(categories)
                .foregroundColor(.white)
                .font(.system(size: 34, weight: .bold))
            
            Spacer()
        }
        .padding(.leading, 16)
        
    }
    
    private var favoriteButton: some View {
        Button {
            withAnimation(.easeInOut(duration: 0.3)) {
                showFavoritesOnly.toggle()
            }
        } label: {
            Image(showFavoritesOnly ? "star.fill" : "star")
                .foregroundColor(.white)
        }
    }
}
