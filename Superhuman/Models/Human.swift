import Foundation
import SwiftUI

struct Human: Hashable, Codable, Identifiable {
    var name: String
    var id: Int
    var isFavorite: Bool
    var category: String
    var state: [String: Int]
    var imageURL: String
    
    var colorHex: String
    var buttonHex: String
    
    var color: Color { Color.hex(colorHex) }
    var button: Color { Color.hex(buttonHex) }
    
    enum CodingKeys: String, CodingKey {
        case name, id, isFavorite, category, state, imageURL
        case colorHex = "colors"
        case buttonHex = "buttonColor"
    }
    
    init(entity: HumanEntity) {
        self.id = Int(entity.id)
        self.name = entity.name ?? ""
        self.isFavorite = entity.isFavorite
        self.category = entity.category ?? ""
        
        if let stateData = entity.state,
           let decoded = try? JSONDecoder().decode([String: Int].self, from: stateData as! Data) {
            self.state = decoded
        } else {
            self.state = [:]
        }
        
        self.imageURL = entity.imageURL ?? ""
        self.colorHex = entity.colors ?? "#000000"
        self.buttonHex = entity.buttonColor ?? "#FFFFFF"
    }
    
    init(name: String, id: Int, isFavorite: Bool, category: String, state: [String: Int], imageURL: String, colorHex: String, buttonHex: String) {
        self.name = name
        self.id = id
        self.isFavorite = isFavorite
        self.category = category
        self.state = state
        self.imageURL = imageURL
        self.colorHex = colorHex
        self.buttonHex = buttonHex
    }
}
