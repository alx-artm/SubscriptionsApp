//
//  PaymentModel.swift
//  Y
//
//  Created by Alex on 4.03.25.
//

import SwiftUI
import SwiftData
import Foundation

@Model
class SubscriptionModel {
    var name: String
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
    
    init(name: String, price: Double, nextPaymentDate: Date, periodicity: Int) {
        self.name = name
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
        SubscriptionModel(name: "Blokline", price: 35, nextPaymentDate: setDate(2025, 3, 31), periodicity: 1),
        SubscriptionModel(name: "Piłka nożna", price: 60, nextPaymentDate: setDate(2025, 4, 3), periodicity: 1),
        SubscriptionModel(name: "Karate", price: 45, nextPaymentDate: setDate(2025, 4, 3), periodicity: 1),
        SubscriptionModel(name: "Szermierka", price: 90, nextPaymentDate: setDate(2025, 4, 5), periodicity: 1),
        SubscriptionModel(name: "Youtube Premium", price: 46.99, nextPaymentDate: setDate(2025, 4, 24), periodicity: 1),
        SubscriptionModel(name: "Youtube Membership", price: 7.99, nextPaymentDate: setDate(2025, 4, 24), periodicity: 1),
        SubscriptionModel(name: "Patreon 1", price: 12.3, nextPaymentDate: setDate(2025, 4, 21), periodicity: 1),
        SubscriptionModel(name: "Patreon 2", price: 5.06, nextPaymentDate: setDate(2025, 4, 3), periodicity: 1),
        SubscriptionModel(name: "Netflix", price: 33, nextPaymentDate: setDate(2025, 4, 8), periodicity: 1),
        SubscriptionModel(name: "Apple One", price: 59.99, nextPaymentDate: setDate(2025, 4, 8), periodicity: 1),
        SubscriptionModel(name: "Orange", price: 35, nextPaymentDate: setDate(2025, 4, 24), periodicity: 1),
        SubscriptionModel(name: "iCloud", price: 49.99, nextPaymentDate: setDate(2025, 4, 12), periodicity: 1),
        SubscriptionModel(name: "T-Mobile", price: 30, nextPaymentDate: setDate(2025, 4, 12), periodicity: 1),
        SubscriptionModel(name: "Vectra", price: 82, nextPaymentDate: setDate(2025, 4, 3), periodicity: 1),
        SubscriptionModel(name: "PKO", price: 17.9, nextPaymentDate: setDate(2025, 4, 2), periodicity: 1),
        SubscriptionModel(name: "inFakt", price: 359.88, nextPaymentDate: setDate(2025, 7, 1), periodicity: 12),
        SubscriptionModel(name: "Figma", price: 750.82, nextPaymentDate: setDate(2026, 3, 2), periodicity: 12),
        SubscriptionModel(name: "Adobe CC", price: 105.35, nextPaymentDate: setDate(2025, 4, 25), periodicity: 1),
        SubscriptionModel(name: "Mobbin", price: 150, nextPaymentDate: setDate(2025, 4, 25), periodicity: 3),
        SubscriptionModel(name: "Media Expert", price: 49.99, nextPaymentDate: setDate(2025, 3, 28), periodicity: 12),
        SubscriptionModel(name: "Allegro Smart", price: 49.99, nextPaymentDate: setDate(2025, 9, 9), periodicity: 12),
        SubscriptionModel(name: "Insurance", price: 1500, nextPaymentDate: setDate(2025, 8, 1), periodicity: 12)
    ]
}
