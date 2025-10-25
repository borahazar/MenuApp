import SwiftUI

struct MenuItemsView: View {
    @State var viewModel = MenuViewModel()
    let columns = [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())]
    var body: some View {
        NavigationStack {
            ScrollView {
                Section {
                    LazyVGrid(columns: columns, spacing: 10) {
                        ForEach(viewModel.filteredItems.filter { $0.menuCategory == .food}, id:\.self) { item in
                            NavigationLink(destination: MenuItemDetailsView(item: item)) {
                                VStack {
                                    Image(item.title)
                                        .resizable()
                                        .frame(width: 100, height: 100)
                                        .clipShape(
                                            Circle()
                                        )
                                    Text(item.title)
                                        .bold()
                                        .foregroundStyle(.black)
                                        .scaledToFit()
                                }
                            }
                        }
                    }
                    .padding(5)
                } header: {
                    Text(MenuCategory.food.rawValue.capitalized)
                        .font(.title2)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .bold()
                        .padding(.horizontal, 10)
                }
                Divider()
                Section {
                    LazyVGrid(columns: columns, spacing: 10) {
                        ForEach(viewModel.filteredItems.filter { $0.menuCategory == .drink}, id:\.self) { item in
                            NavigationLink(destination: MenuItemDetailsView(item: item)) {
                                VStack {
                                    Image(item.title)
                                        .resizable()
                                        .frame(width: 100, height: 100)
                                        .clipShape(
                                            Circle()
                                        )
                                    Text(item.title)
                                        .bold()
                                        .foregroundStyle(.black)
                                        .scaledToFit()
                                }
                            }
                        }
                    }
                    .padding(5)
                } header: {
                    Text(MenuCategory.drink.rawValue.capitalized)
                        .font(.title2)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .bold()
                        .padding(.horizontal, 10)
                }
                Divider()
                Section {
                    LazyVGrid(columns: columns, spacing: 10) {
                        ForEach(viewModel.filteredItems.filter { $0.menuCategory == .dessert}, id:\.self) { item in
                            NavigationLink(destination: MenuItemDetailsView(item: item)) {
                                VStack {
                                    Image(item.title)
                                        .resizable()
                                        .frame(width: 100, height: 100)
                                        .clipShape(
                                            Circle()
                                        )
                                    Text(item.title)
                                        .bold()
                                        .foregroundStyle(.black)
                                        .scaledToFit()
                                }
                            }
                        }
                    }
                    .padding(5)
                } header: {
                    Text(MenuCategory.dessert.rawValue.capitalized)
                        .font(.title2)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .bold()
                        .padding(.horizontal, 10)
                }
            }
            .navigationTitle("Menu")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    NavigationLink {
                        MenuItemsOptionView(viewModel: viewModel)
                    } label: {
                        Image(systemName: "slider.horizontal.3")
                            .font(.title2)
                    }
                }
            }
        
        }
    }
}

#Preview {
    MenuItemsView()
}

