import SwiftUI

struct CachedImageView: View {
    let imageURL: String
    let placeholder: String
    let width: CGFloat?
    let height: CGFloat?
    
    @State private var image: UIImage?
    @State private var isLoading = true
    @State private var hasError = false
    
    init(imageURL: String, placeholder: String = "photo", width: CGFloat? = nil, height: CGFloat? = nil) {
        self.imageURL = imageURL
        self.placeholder = placeholder
        self.width = width
        self.height = height
    }
    
    var body: some View {
        Group {
            if isLoading {
                ProgressView()
                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
                    .frame(width: width ?? 100, height: height ?? 164)
            } else if hasError {
                Image(systemName: placeholder)
                    .resizable()
                    .scaledToFit()
                    .frame(width: width, height: height)
                    .foregroundColor(.white.opacity(0.7))
                    .background(Color.black.opacity(0.3))
                    .cornerRadius(8)
            } else if let image = image {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
                    .frame(width: width, height: height)
            } else {
                Image(systemName: placeholder)
                    .resizable()
                    .scaledToFit()
                    .frame(width: width, height: height)
                    .foregroundColor(.white.opacity(0.7))
                    .background(Color.black.opacity(0.3))
                    .cornerRadius(8)
            }
        }
        .onAppear {
            loadImage()
        }
    }
    
    private func loadImage() {
        Task {
            isLoading = true
            hasError = false
            
            if let loadedImage = await ImageStorage.shared.loadImage(from: imageURL) {
                await MainActor.run {
                    self.image = loadedImage
                    self.isLoading = false
                }
            } else {
                await MainActor.run {
                    self.hasError = true
                    self.isLoading = false
                }
            }
        }
    }
}

