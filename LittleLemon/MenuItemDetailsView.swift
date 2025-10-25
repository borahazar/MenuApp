import SwiftUI

struct MenuItemDetailsView: View {
    let item: MenuItem
    var body: some View {
        ScrollView {
            Text(item.title)
                .bold()
                .font(.headline)
            Image(item.title)
                .resizable()
                .scaledToFit()
                .frame(width: 400, height: 500)
            VStack {
                Text("Price:")
                    .bold()
                    .font(.headline)
                Text("$\(item.price, specifier: "%.2f")")
            }
            VStack {
                Text("Ordered:")
                    .bold()
                    .font(.headline)
                Text("\(item.orderCount)")
            }
            VStack {
                Text("Ingredients:")
                    .bold()
                    .font(.headline)
                ForEach(item.ingredients, id: \.self) { ingredient in
                    Text(ingredient.rawValue)
                }
            }
        }
    }
}
