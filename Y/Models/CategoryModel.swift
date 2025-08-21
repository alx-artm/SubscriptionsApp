//
//  SubscriptionGroupModel.swift
//  Y
//
//  Created by Alex on 18.03.25.
//

import SwiftData
import SwiftUI
import Foundation

@Model
class CategoryModel {
    var name: String = ""
    var sortOrder: Int = 0
    var subscriptions: [SubscriptionModel] = []
    
    var sortedSubscriptions: [SubscriptionModel] {
        subscriptions.sorted { sub1, sub2 in
            sub1.nextPaymentDate < sub2.nextPaymentDate
        }
    }
    
    var totalBalance: Double {
        sortedSubscriptions.reduce(0) { result, subscription in
            result + subscription.balance
        }
    }
    
    init(name: String = "Noname", sortOrder: Int = 0) {
        self.name = name
        self.sortOrder = sortOrder
    }
}

extension CategoryModel {
    static let sampleData = [
        CategoryModel(name: "Saveli", sortOrder: 0),
        CategoryModel(name: "Entertainment", sortOrder: 1),
        CategoryModel(name: "Utility", sortOrder: 2),
        CategoryModel(name: "Office", sortOrder: 3),
        CategoryModel(name: "Delivery", sortOrder: 4),
        CategoryModel(name: "Car", sortOrder: 5),
    ]
}
