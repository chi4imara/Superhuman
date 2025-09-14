import SwiftUI

struct StatesView: View {
    var key: String
    var value: Int
    
    var body: some View {
        HStack {
            Text("\(value)")
                .padding(.trailing)
                .foregroundStyle(.white)
                .font(.system(size: 17, weight: .bold))
            
            Text(key)
                .foregroundStyle(.white)
                .font(.system(size: 17, weight: .semibold))
                .opacity(0.38)
        }
    }
}
