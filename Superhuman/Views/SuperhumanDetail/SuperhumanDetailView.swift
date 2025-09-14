import SwiftUI

struct SuperhumanDetailView: View {
    @Binding var human: Human
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack {
            title
            image
            states
            Spacer()
            favoriteButton
        }
        .navigationBarBackButtonHidden(true)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(
            backgroundColor
                .ignoresSafeArea()
        )
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                backButton
            }
        }
    }
    
    private var title: some View {
        Text(human.name)
            .padding(.top, 8)
            .padding(.bottom, 37)
            .foregroundStyle(.white)
            .font(.system(size: 34, weight: .bold))
    }
    
    private var image: some View {
        CachedImageView(imageURL: human.imageURL, width: 200, height: 200)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .padding(.bottom, 40)
    }
    
    private var states: some View {
        VStack(alignment: .leading) {
            ForEach(human.state.sorted(by: { $0.key < $1.key }), id: \.key) { key, value in
                StatesView(key: key, value: value)
                    .padding(.bottom, 24)
                    .padding(.horizontal)
            }
        }
    }
    
    private var backgroundColor: some View {
        LinearGradient(
            stops: [
                .init(color: human.color, location: 0.5),
                .init(color: .black, location: 0.9),
            ],
            startPoint: .top,
            endPoint: .bottom
        )
    }
    
    private var backButton: some View {
        Button {
            dismiss()
        } label: {
            Image(systemName: "chevron.left")
                .foregroundColor(.white)
                .font(.system(size: 20, weight: .semibold))
        }
    }
    
    private var favoriteButton: some View {
        ButtonAddToFavoritesView(human: $human, color: human.button)
            .padding(.horizontal)
            .padding(.bottom, 24)
    }
}
