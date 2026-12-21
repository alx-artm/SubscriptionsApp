//
//  SubscriptionModel.swift
//  Y
//
//  Created by Alex on 4.03.25.
//

import SwiftUI
import SwiftData
import Foundation

@Model
class SubscriptionModel {
    var title: String
    var price: Double
    var category: CategoryModel?
    
    var topUpChunk: Double {
        price / Double(periodicity)
    }
    
    var balance: Double {
        var result = 0.0
        if monthsUntilNextPayment <= periodicity {
            result = Double(periodicity - monthsUntilNextPayment) * topUpChunk
        }
        return result
    }
    
    var nextPaymentDate: Date
    
    var periodicity: Int
   
    var isPaymentWeek: Bool {
        nextPaymentDate.isSameWeek(Date())
    }
    
    var isPaymentMonth: Bool {
        nextPaymentDate.isSameMonth(Date())
    }
    
    var monthsUntilNextPayment: Int {
        return getMonthsAmount(from: Date(), to: nextPaymentDate)
    }
    
    func normalizeTitle() {
        title = title.trimmingCharacters(in: .whitespacesAndNewlines)
    }
    
    init(title: String, price: Double, nextPaymentDate: Date, periodicity: Int) {
        self.title = title
        self.price = price
        self.nextPaymentDate = nextPaymentDate
        self.periodicity = periodicity
    }
}

extension SubscriptionModel {
    func updateNextPaymentDate() {
        while nextPaymentDate < Date() {
            nextPaymentDate = nextPaymentDate.addMonths(periodicity)
        }
    }
}

extension SubscriptionModel {
    static let sampleData = [
        SubscriptionModel(title: "Gym", price: 30, nextPaymentDate: setDate(2025, 3, 31), periodicity: 1),
        SubscriptionModel(title: "Swimming Pool", price: 40, nextPaymentDate: setDate(2025, 4, 3), periodicity: 1),
        SubscriptionModel(title: "Yoga Class", price: 50, nextPaymentDate: setDate(2025, 4, 3), periodicity: 1),
        SubscriptionModel(title: "Language Course", price: 80, nextPaymentDate: setDate(2025, 4, 5), periodicity: 1),
        SubscriptionModel(title: "YouTube Premium", price: 13.99, nextPaymentDate: setDate(2025, 4, 24), periodicity: 1),
        SubscriptionModel(title: "Spotify", price: 11.99, nextPaymentDate: setDate(2025, 4, 24), periodicity: 1),
        SubscriptionModel(title: "Podcast App", price: 4.99, nextPaymentDate: setDate(2025, 4, 21), periodicity: 1),
        SubscriptionModel(title: "News Digest", price: 5.99, nextPaymentDate: setDate(2025, 4, 3), periodicity: 1),
        SubscriptionModel(title: "Netflix", price: 15.49, nextPaymentDate: setDate(2025, 4, 8), periodicity: 1),
        SubscriptionModel(title: "Apple One", price: 19.95, nextPaymentDate: setDate(2025, 4, 8), periodicity: 1),
        SubscriptionModel(title: "Mobile Plan", price: 25, nextPaymentDate: setDate(2025, 4, 24), periodicity: 1),
        SubscriptionModel(title: "iCloud+", price: 2.99, nextPaymentDate: setDate(2025, 4, 12), periodicity: 1),
        SubscriptionModel(title: "Internet", price: 45, nextPaymentDate: setDate(2025, 4, 12), periodicity: 1),
        SubscriptionModel(title: "Electricity", price: 60, nextPaymentDate: setDate(2025, 4, 3), periodicity: 1),
        SubscriptionModel(title: "Bank Account", price: 5, nextPaymentDate: setDate(2025, 4, 2), periodicity: 1),
        SubscriptionModel(title: "Accounting App", price: 120, nextPaymentDate: setDate(2025, 7, 1), periodicity: 12),
        SubscriptionModel(title: "Figma", price: 180, nextPaymentDate: setDate(2026, 3, 2), periodicity: 12),
        SubscriptionModel(title: "Adobe CC", price: 59.99, nextPaymentDate: setDate(2025, 4, 25), periodicity: 1),
        SubscriptionModel(title: "Design Library", price: 30, nextPaymentDate: setDate(2025, 4, 25), periodicity: 3),
        SubscriptionModel(title: "Online Store Plus", price: 49.99, nextPaymentDate: setDate(2025, 3, 28), periodicity: 12),
        SubscriptionModel(title: "Grocery Delivery", price: 60, nextPaymentDate: setDate(2025, 9, 9), periodicity: 12),
        SubscriptionModel(title: "Car Insurance", price: 600, nextPaymentDate: setDate(2025, 8, 1), periodicity: 12)
    ]
}
