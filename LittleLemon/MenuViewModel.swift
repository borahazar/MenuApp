import Foundation
import Observation

@Observable
final class MenuViewModel {
    var selectedCategories: [MenuCategory] = [.food, .drink, .dessert]
    var sortOption: SortOption = .mostPopular
    var filteredItems: [MenuItem] {
        let filtered = mockData.filter { selectedCategories.contains($0.menuCategory)}
        
        switch sortOption {
        case .mostPopular:
            return filtered.sorted { $0.orderCount > $1.orderCount }
        case .priceAscending:
            return filtered.sorted { $0.price < $1.price }
        case .alphabetical:
            return filtered.sorted { $0.title < $1.title }
        }
    }
    let mockData = [
        MenuItem(title: "Margherita Pizza", price: 12.99, menuCategory: .food, orderCount: 45, ingredients: [.tomatoSauce, .pasta]),
        MenuItem(title: "Caesar Salad", price: 8.99, menuCategory: .food, orderCount: 32, ingredients: [.spinach, .carrot]),
        MenuItem(title: "Grilled Chicken", price: 15.99, menuCategory: .food, orderCount: 58, ingredients: [.broccoli, .carrot]),
        MenuItem(title: "Spaghetti Bolognese", price: 13.49, menuCategory: .food, orderCount: 67, ingredients: [.pasta, .tomatoSauce]),
        MenuItem(title: "Veggie Wrap", price: 9.99, menuCategory: .food, orderCount: 28, ingredients: [.spinach, .broccoli, .carrot]),
        MenuItem(title: "Fish Tacos", price: 14.99, menuCategory: .food, orderCount: 41, ingredients: [.carrot, .spinach]),
        MenuItem(title: "Mushroom Risotto", price: 16.99, menuCategory: .food, orderCount: 23, ingredients: [.pasta, .spinach]),
        MenuItem(title: "BBQ Burger", price: 11.99, menuCategory: .food, orderCount: 72, ingredients: [.tomatoSauce]),
        MenuItem(title: "Spinach Quiche", price: 10.49, menuCategory: .food, orderCount: 19, ingredients: [.spinach, .broccoli]),
        MenuItem(title: "Pesto Pasta", price: 12.49, menuCategory: .food, orderCount: 54, ingredients: [.pasta, .spinach]),
        MenuItem(title: "Stuffed Peppers", price: 13.99, menuCategory: .food, orderCount: 36, ingredients: [.carrot, .tomatoSauce]),
        MenuItem(title: "Garden Soup", price: 7.99, menuCategory: .food, orderCount: 44, ingredients: [.broccoli, .carrot, .spinach]),
        MenuItem(title: "Coca-Cola", price: 2.49, menuCategory: .drink, orderCount: 120, ingredients: [.ice]),
        MenuItem(title: "Iced Tea", price: 2.99, menuCategory: .drink, orderCount: 95, ingredients: [.ice, .lemon]),
        MenuItem(title: "Lemonade", price: 3.49, menuCategory: .drink, orderCount: 87, ingredients: [.lemon, .ice]),
        MenuItem(title: "Sparkling Water", price: 2.29, menuCategory: .drink, orderCount: 60, ingredients: [.ice]),
        MenuItem(title: "Apple Juice", price: 3.79, menuCategory: .drink, orderCount: 55, ingredients: [.apple]),
        MenuItem(title: "Latte", price: 4.49, menuCategory: .drink, orderCount: 82, ingredients: [.milk, .coffee]),
        MenuItem(title: "Cappuccino", price: 4.29, menuCategory: .drink, orderCount: 76, ingredients: [.milk, .coffee]),
        MenuItem(title: "Espresso", price: 2.19, menuCategory: .drink, orderCount: 64, ingredients: [.coffee]),
        MenuItem(title: "Chocolate Lava Cake", price: 6.99, menuCategory: .dessert, orderCount: 48, ingredients: [.chocolate, .vanilla, .whippedCream]),
        MenuItem(title: "Strawberry Cheesecake", price: 5.99, menuCategory: .dessert, orderCount: 52, ingredients: [.strawberry, .vanilla]),
        MenuItem(title: "Banana Split", price: 6.49, menuCategory: .dessert, orderCount: 37, ingredients: [.banana, .iceCream, .chocolate, .nuts, .whippedCream]),
        MenuItem(title: "Tiramisu", price: 6.29, menuCategory: .dessert, orderCount: 41, ingredients: [.coffee, .vanilla, .chocolate])
    ]
}
