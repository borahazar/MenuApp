import Testing
@testable import LittleLemon

struct LittleLemonTests {
    @Test func defaultCategoriesAreAllSelected() async throws {
        let viewModel =  LittleLemon.MenuViewModel()
        #expect(viewModel.selectedCategories == [.food, .drink, .dessert])
    }
    @Test func testMostPopularSorting() async throws {
        let viewModel =  MenuViewModel()
        let items =  viewModel.filteredItems
        #expect(items == items.sorted { $0.orderCount > $1.orderCount} )
    }
    @Test func testPriceSorting() async throws {
        let viewModel =  MenuViewModel()
        viewModel.sortOption = .priceAscending
        let items =  viewModel.filteredItems
        #expect(items == items.sorted { $0.price < $1.price})
    }
    @Test func testAlphabeticalSorting() async throws {
        let viewModel =  MenuViewModel()
        viewModel.sortOption = .alphabetical
        let items =  viewModel.filteredItems
        #expect(items == items.sorted { $0.title < $1.title })
    }
    @Test func testEmptyFilterReturnsNothing() async throws {
        var viewModel =  MenuViewModel()
        viewModel.selectedCategories = []
        #expect(viewModel.filteredItems.isEmpty)
    }
    @Test func testFilteringBySingleCategory() async throws {
        let viewModel = MenuViewModel()
        viewModel.selectedCategories = [.drink]
        let items = viewModel.filteredItems
        #expect(items.allSatisfy { $0.menuCategory == .drink })
    }
    
}
