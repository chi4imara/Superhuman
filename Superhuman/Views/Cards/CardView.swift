import SwiftUI

struct CardView: View {
    @Binding var human: Human
    
    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                title
                stats
            }
            .padding(.bottom, 16)
            .padding(.leading, 17)
            Spacer()
            image
        }
        .frame(maxWidth: .infinity)
        .background(human.color)
    }
    
    private var title: some View {
        HStack {
            FavoriteButtonView(human: $human)
                .padding(.trailing, 8)
            
            Text(human.name)
                .foregroundColor(.white)
                .font(.system(size: 22, weight: .semibold))
        }
        .padding(.bottom, 18)
        .padding(.top, 13)
    }
    
    private var stats: some View {
        ForEach(human.state.sorted(by: { $0.key < $1.key }), id: \.key) { index, states in
            StatesInCardView(index: index, states: states)
        }
    }
    
    private var image: some View {
        CachedImageView(imageURL: human.imageURL, width: 100, height: 164)
            .padding(16)
            .padding(.trailing)
    }
}
