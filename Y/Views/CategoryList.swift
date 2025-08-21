//
//  GroupsView.swift
//  Y
//
// 
//

import SwiftUI
import SwiftData

struct CategoryList: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var categories: [CategoryModel]
    @State private var selectedCategory: CategoryModel?
    
    var body: some View {
        NavigationStack {
            List(categories) { category in
                NavigationLink {
                    CategoryEdit(category: category)
                } label: {
                    Text(category.name)
                }
            }
            .navigationTitle("Groups")
            .toolbar {
                Button("New category", systemImage: "plus", action: createCategory)
            }
            .sheet(item: $selectedCategory) { category in
                CategoryEdit(category: category)
            }
        }
    }
    
    private func createCategory() {
        let newCategory = CategoryModel()
        newCategory.name = "Test"
        modelContext.insert(newCategory)
    }
}
