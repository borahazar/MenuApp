import Foundation

protocol MenuItemProtocol: Identifiable, Hashable {
    var id: UUID { get set }
    var price: Double { get }
    var title: String { get }
    var menuCategory: MenuCategory { get }
    var orderCount: Int { get set }
    var ingredients: [Ingredient] { get set }
}

struct MenuItem: MenuItemProtocol {
    var id = UUID()
    var title: String
    var price: Double
    var menuCategory: MenuCategory
    var orderCount: Int
    var ingredients: [Ingredient]
}
