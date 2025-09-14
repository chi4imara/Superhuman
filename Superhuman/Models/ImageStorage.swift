import Foundation
import SwiftUI

class ImageStorage: ObservableObject {
    static let shared = ImageStorage()
    
    private let fileManager = FileManager.default
    private let cacheDirectory: URL
    
    private init() {
        let documentsPath = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first!
        cacheDirectory = documentsPath.appendingPathComponent("ImageCache")
        
        if !fileManager.fileExists(atPath: cacheDirectory.path) {
            try? fileManager.createDirectory(at: cacheDirectory, withIntermediateDirectories: true)
        }
    }
    
    private func localPath(for url: String) -> URL {
        let fileName = url.addingPercentEncoding(withAllowedCharacters: .urlHostAllowed) ?? "unknown"
        return cacheDirectory.appendingPathComponent("\(fileName).png")
    }
    
    func hasCachedImage(for url: String) -> Bool {
        let localPath = localPath(for: url)
        return fileManager.fileExists(atPath: localPath.path)
    }
    
    func getCachedImage(for url: String) -> UIImage? {
        let localPath = localPath(for: url)
        guard let data = try? Data(contentsOf: localPath) else { return nil }
        return UIImage(data: data)
    }
    
    func cacheImage(_ image: UIImage, for url: String) {
        let localPath = localPath(for: url)
        guard let data = image.pngData() else { return }
        try? data.write(to: localPath)
    }
    
    func loadImage(from url: String) async -> UIImage? {
        if let cachedImage = getCachedImage(for: url) {
            return cachedImage
        }
        
        guard let imageURL = URL(string: url) else { return nil }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: imageURL)
            guard let image = UIImage(data: data) else { return nil }
            
            cacheImage(image, for: url)
            return image
        } catch {
            print("Ошибка загрузки изображения: \(error)")
            return nil
        }
    }
    
    func clearCache() {
        try? fileManager.removeItem(at: cacheDirectory)
        try? fileManager.createDirectory(at: cacheDirectory, withIntermediateDirectories: true)
    }
    
    func getCacheSize() -> Int64 {
        guard let enumerator = fileManager.enumerator(at: cacheDirectory, includingPropertiesForKeys: [.fileSizeKey]) else {
            return 0
        }
        
        var totalSize: Int64 = 0
        for case let fileURL as URL in enumerator {
            if let fileSize = try? fileURL.resourceValues(forKeys: [.fileSizeKey]).fileSize {
                totalSize += Int64(fileSize)
            }
        }
        return totalSize
    }
    
    func getCacheSizeFormatted() -> String {
        let size = getCacheSize()
        let formatter = ByteCountFormatter()
        formatter.allowedUnits = [.useKB, .useMB]
        formatter.countStyle = .file
        return formatter.string(fromByteCount: size)
    }
}
