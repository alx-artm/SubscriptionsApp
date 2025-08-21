//
//  SubscriptionEdit.swift
//  Y
//
//  Created by Alex on 5.03.25.
//

import SwiftData
import SwiftUI

struct SubscriptionEdit: View {
    @Environment(\.dismiss) var dismiss
    @Environment(\.modelContext) var modelContext
    @Bindable var subscription: SubscriptionModel
    @Query(sort: \CategoryModel.name) private var categories: [CategoryModel]
    
    var body: some View {
        Form{
            Section("Name") {
                TextField("name", text: $subscription.name)
            }
            
            Section("Price") {
                TextField("Price", value: $subscription.price, format: .number)
            }
            
            Section("Date") {
                DatePicker("Next Payment Date", selection: $subscription.nextPaymentDate, in: Date()...Date.distantFuture, displayedComponents: .date)
                Stepper("Periodicity \(subscription.periodicity.formatted()) month(s)", value: $subscription.periodicity, in: 1...12)
            }
            
            Section("Category") {
                Picker("Category", selection: $subscription.category) {
                    Text("Select").tag(nil as CategoryModel?)
                    ForEach(categories) { category in
                        Text(category.name).tag(category)
                    }
                }
            }
            
            Section("#DEBUG"){
                Text("Balance: \(subscription.balance.formatted(.number.precision (.fractionLength(2))))")
            }
        }
        .listSectionSpacing(0)
        
        .navigationTitle("Edit subscription")
        .navigationBarTitleDisplayMode(.inline)
        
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
        
        .toolbar {
            ToolbarItemGroup(placement: .confirmationAction) {
                Menu {
                    Button("Delete", systemImage: "trash", role: .destructive) {
                        modelContext.delete(subscription)
                        try! modelContext.save()
                        dismiss()
                    }
                } label: {
                    Image(systemName: "ellipsis")
                }
            }
        }
    }
}


