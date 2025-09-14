import SwiftUI

struct ButtonAddToFavoritesView: View {
    @Binding var human: Human
    @Environment(ModelData.self) var modelData
    var color: Color
    
    var body: some View {
        Button {
            withAnimation(.easeInOut(duration: 0.3)) {
                human.isFavorite.toggle()
                modelData.update(human)
            }
        } label: {
            Text(human.isFavorite ? "In favorites" : "Add to favorites")
                .font(.system(size: 17, weight: .semibold))
                .frame(maxWidth: .infinity, minHeight: 60)
                .foregroundColor(human.isFavorite ? .black : color)
                .background(human.isFavorite ? color : Color.clear)
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(color, lineWidth: 2)
                )
                .cornerRadius(16)
        }
        .contentShape(Rectangle())
        .animation(.easeInOut(duration: 0.3), value: human.isFavorite)
    }
}
