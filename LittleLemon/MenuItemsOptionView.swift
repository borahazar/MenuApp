import SwiftUI

struct MenuItemsOptionView: View {
    @Environment(\.dismiss) var dismiss
    @Bindable var viewModel: MenuViewModel
    var body: some View {
        List {
            Section {
                ForEach([MenuCategory.food, MenuCategory.drink, MenuCategory.dessert], id: \.self) { category in
                    Button {
                        if viewModel.selectedCategories.contains(category) {
                            viewModel.selectedCategories.removeAll(where: { $0 == category })
                        } else {
                            viewModel.selectedCategories.append(category)
                        }
                    } label: {
                        HStack {
                            Text(category.rawValue.capitalized)
                            Spacer()
                            if viewModel.selectedCategories.contains(category) {
                                Image(systemName: "checkmark")
                            }
                        }
                    }
                }
            } header: {
                Text("SELECTED CATEGORIES")
            }
            
            Section {
                ForEach([SortOption.mostPopular, SortOption.priceAscending, SortOption.alphabetical], id: \.self) { option in
                    Button {
                        viewModel.sortOption = option
                    } label: {
                        HStack {
                            Text(option.rawValue)
                            Spacer()
                            if viewModel.sortOption == option {
                                Image(systemName: "checkmark")
                            }
                        }
                    }
                }
            } header: {
                Text("SORT BY")
            }
        }
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Done") {
                    dismiss()
                }
            }
        }
        .navigationTitle("Filter")
    }
}
