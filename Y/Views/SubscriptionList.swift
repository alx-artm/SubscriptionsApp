//
//  SubscriptionList.swift
//  Y
//
//  Created by Alex on 4.03.25.
//

import SwiftUI
import SwiftData
import Foundation

struct SubscriptionList: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \SubscriptionModel.nextPaymentDate) private var subscriptions: [SubscriptionModel]
    @Query(sort: \CategoryModel.sortOrder) private var categories: [CategoryModel]
    @State private var selectedSubscription: SubscriptionModel?
    @State private var selectedCategory: CategoryModel?
    
    var subscriptionsWithoutCategory: [SubscriptionModel] {
        subscriptions.filter {
            $0.category == nil
        }
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    DataView()
                }
                
                ForEach(categories) { category in
                    Section {
                        ForEach(category.sortedSubscriptions) { subscription in
                            NavigationLink {
                                SubscriptionEdit(subscription: subscription)
                            } label: {
                                SubscriptionRowLabel(subscription: subscription)
                            }
                        }
                    } header: {
                        HStack {
                            Text(category.name)
                            Text(category.totalBalance.formatted())
                            Spacer()
                            Group {
                                Button("New item", systemImage: "plus") {
                                    addSubitem(category: category)
                                }
                                
                                Button("Edit", systemImage: "ellipsis") {
                                    selectedCategory = category
                                }
                            }
                            .labelStyle(.iconOnly)
                        }
                    }
                    
                }
                
                if !subscriptionsWithoutCategory.isEmpty {
                    Section("Other") {
                        ForEach(subscriptionsWithoutCategory) { subscription in
                            NavigationLink {
                                SubscriptionEdit(subscription: subscription)
                            } label: {
                                SubscriptionRowLabel(subscription: subscription)
                            }
                        }
                    }
                }
            }
            
            .navigationBarTitle("Subscriptions")
            .navigationBarTitleDisplayMode(.inline)
            
            .sheet(item: $selectedSubscription) { item in
                NavigationStack {
                    SubscriptionEdit(subscription: item)
                }
            }
            
            .toolbar {
                Button("New category", systemImage: "folder.badge.plus", action: createCategory)
            }
            
            .sheet(item: $selectedCategory) { category in
                NavigationStack {
                    CategoryEdit(category: category)
                }
            }
        }
        
        .onAppear{
            updateAllNextPaymentDates()
        }
        
        .refreshable {
            updateAllNextPaymentDates()
        }
        
        
    }
    
    func addSubscription() {
        let newSubscription = SubscriptionModel(name: "Netflix", price: 29, nextPaymentDate: setDate(2025, 3, 31), periodicity: 3)
        modelContext.insert(newSubscription)
        selectedSubscription = newSubscription
    }
    
    func addSubitem(category: CategoryModel) {
        let newSubscription = SubscriptionModel(name: "Netflix", price: 29, nextPaymentDate: setDate(2025, 3, 31), periodicity: 3)
        category.subscriptions.append(newSubscription)
        selectedSubscription = newSubscription
    }
    
    func updateAllNextPaymentDates() {
        for subscription in subscriptions {
            subscription.updateNextPaymentDate()
        }
        try? modelContext.save()
    }
    
    private func createCategory() {
        let categoriesCount = categories.count
        let newCategory = CategoryModel(sortOrder: categoriesCount)
        newCategory.name = "Test"
        modelContext.insert(newCategory)
        selectedCategory = newCategory
    }
}

struct SubscriptionRowLabel: View {
    let currencyCode = Locale.current.currency?.identifier ?? "USD"
    let subscription: SubscriptionModel
    
    var body: some View {
        HStack {
            Text(subscription.name)
            Spacer()
            Text(subscription.nextPaymentDate.formatted(.dateTime.day().month()))
                .foregroundStyle(.secondary)
            HStack(spacing: 4) {
                Text(subscription.balance.formatted(.number.precision(.fractionLength(0))))
                Text("/")
                    .foregroundStyle(.secondary)
                Text("\(subscription.price.formatted(.number.precision(.fractionLength(0)))) \(currencyCode)")
            }
        }
    }
}
