import SwiftUI

struct CacheSettingsView: View {
    @State private var cacheSize: String = "Загрузка..."
    @State private var showingClearAlert = false
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Настройки кэша")
                .font(.title2)
                .fontWeight(.bold)
                .padding(.top)
            
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    Text("Размер кэша:")
                        .font(.headline)
                    Spacer()
                    Text(cacheSize)
                        .foregroundColor(.secondary)
                }
                
                Text("Изображения сохраняются локально для быстрой загрузки при повторном открытии приложения.")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.leading)
            }
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(12)
            
            Button("Очистить кэш") {
                showingClearAlert = true
            }
            .foregroundColor(.red)
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(12)
            
            Spacer()
        }
        .padding()
        .onAppear {
            updateCacheSize()
        }
        .alert("Очистить кэш", isPresented: $showingClearAlert) {
            Button("Отмена", role: .cancel) { }
            Button("Очистить", role: .destructive) {
                clearCache()
            }
        } message: {
            Text("Все кэшированные изображения будут удалены. При следующем открытии они будут загружены заново.")
        }
    }
    
    private func updateCacheSize() {
        cacheSize = ImageStorage.shared.getCacheSizeFormatted()
    }
    
    private func clearCache() {
        ImageStorage.shared.clearCache()
        updateCacheSize()
    }
}

