//
//  CategoryEdit.swift
//  Y
//
// 
//

import SwiftUI
import SwiftData

struct CategoryEdit: View {
    @Environment(\.dismiss) var dismiss
    @Environment(\.modelContext) var modelContext
    @Bindable var category: CategoryModel
    
    var body: some View {
        Form {
            TextField("Name", text: $category.name)
        }
        .navigationTitle("Edit category")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItemGroup(placement: .confirmationAction) {
                Menu {
                    Button("Delete", systemImage: "trash", role: .destructive) {
                        modelContext.delete(category)
                        try! modelContext.save()
                        dismiss()
                    }
                } label: {
                    Image(systemName: "ellipsis")
                }
            }
        }
        
        .safeAreaInset(edge: .bottom, content: {
            Button {
                dismiss()
            } label: {
                Text("Done")
                    .frame(maxWidth: .infinity)
            }
            .controlSize(.extraLarge)
            .buttonStyle(.borderedProminent)
            .padding()
        })
    }
}
