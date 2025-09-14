import SwiftUI

struct StatesInCardView: View {
    var index: String
    var states: Int
    
    var body: some View {
        HStack {
            Text("\(states)")
                .padding(.trailing, 10)
                .foregroundColor(.white)
                .font(.system(size: 17, weight: .semibold))
            
            Text(String(index.prefix(3)))
                .foregroundColor(.white)
                .font(.system(size: 17, weight: .semibold))
                .opacity(0.38)
        }
    }
}
