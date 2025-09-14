import SwiftUI
import CoreData

struct FavoriteButtonView: View {
    @Binding var human: Human
    @Environment(ModelData.self) var modelData
    
    var body: some View {
        Button {
            human.isFavorite.toggle()
            modelData.update(human)
        } label: {
            Image(human.isFavorite ? "star.fill" : "star")
                .foregroundColor(human.isFavorite ? .yellow : .gray)
                .font(.system(size: 20))
        }
        .buttonStyle(PlainButtonStyle())
    }
}
