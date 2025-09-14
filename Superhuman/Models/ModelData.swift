import Foundation
import CoreData

@Observable
class ModelData {
    var superhuman: [Human] = []
    
    private let context = PersistenceController.shared.container.viewContext
    
    init() {
        loadFromCoreData()
    }
    
    func loadFromCoreData() {
        let request: NSFetchRequest<HumanEntity> = HumanEntity.fetchRequest()
        do {
            let entities = try context.fetch(request)
            if entities.isEmpty {
                self.superhuman = load("superhero.json")
                saveToCoreData()
                preloadImages()
            } else {
                self.superhuman = entities.map { Human(entity: $0) }
            }
        } catch {
            fatalError("Ошибка загрузки из Core Data: \(error)")
        }
    }
    
    private func preloadImages() {
        Task {
            for human in superhuman {
                _ = await ImageStorage.shared.loadImage(from: human.imageURL)
            }
        }
    }
    
    func saveToCoreData() {
        for human in superhuman {
            let entity = HumanEntity(context: context)
            entity.id = Int64(human.id)
            entity.name = human.name
            entity.isFavorite = human.isFavorite
            entity.category = human.category
            if let encoded = try? JSONEncoder().encode(human.state) {
                entity.state = encoded as NSObject
            }
            entity.imageURL = human.imageURL
            entity.colors = human.colorHex
            entity.buttonColor = human.buttonHex
        }
        do {
            try context.save()
        } catch {
            print("Ошибка сохранения: \(error)")
        }
    }
    
    func update(_ human: Human) {
        let request: NSFetchRequest<HumanEntity> = HumanEntity.fetchRequest()
        request.predicate = NSPredicate(format: "id == %d", human.id)
        if let entity = try? context.fetch(request).first {
            entity.isFavorite = human.isFavorite
            if let encoded = try? JSONEncoder().encode(human.state) {
                entity.state = encoded as NSObject
            }
            do {
                try context.save()
            } catch {
                print("Ошибка обновления: \(error)")
            }
        }
    }
}


func load<T: Decodable>(_ filename: String) -> T {
    
    let data: Data
    
    guard let file = Bundle.main.url(forResource: filename, withExtension: nil)
    else {
        fatalError("Couldn't find \(filename) in main bundle.")
    }
    
    do {
        data = try Data(contentsOf: file)
    } catch {
        fatalError("Couldn't load \(filename) from main bundle:\n\(error)")
    }
    
    do {
        let decoder = JSONDecoder()
        return try decoder.decode(T.self, from: data)
    } catch {
        fatalError("Couldn't parse \(filename) as \(T.self):\n\(error)")
    }
}
