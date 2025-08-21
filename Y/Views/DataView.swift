//
//  DataView.swift
//  Y
//
//  Created by Alex on 20.03.25.
//

import SwiftUI
import SwiftData
import Foundation

struct DataView: View {
    @Query private var subscriptions: [SubscriptionModel]
    
    //MARK: - Q3 Month, total
    var totalPayThisMonth: Double {
        subscriptions.reduce(0) { result, subscription in
            subscription.isPaymentMonth ? result + subscription.price : result
        }
    }
    
    var keepForLater: Double {
        var result: Double = 0
        for subscription in subscriptions {
            if !subscription.isPaymentMonth {
                result += subscription.balance
            }
        }
        return result
    }
    
    var totalBalance: Double {
        totalPayThisMonth + keepForLater
    }
    
    //MARK: - Average = берем суммируем все месячные подписки + суммируем all chunks (ничего не делим)
    func average(items: [SubscriptionModel]) -> Double {
        var result: Double = 0
        for subscription in subscriptions {
            if subscription.periodicity == 1 && subscription.periodicity > subscription.monthsUntilNextPayment {
                result += subscription.price
            } else if subscription.periodicity > 1 && subscription.periodicity > subscription.monthsUntilNextPayment {
                result += subscription.price / Double(subscription.periodicity)
            }
        }
        return result
    }
    
    var body: some View {
        Text("Pay this month, total: \(totalPayThisMonth.formatted(.number.precision(.fractionLength(2))))")
        
        Text("Keep for later: \(keepForLater.formatted(.number.precision(.fractionLength(2))))")
        
        Text("Total balance: \(totalBalance.formatted(.number.precision(.fractionLength(2))))")
        
        Text("Month Average: \(average(items: subscriptions).formatted(.number.precision(.fractionLength(2))))")
    }
}



// Q1 Week, total
//var totalPayThisWeek: Double {
//    subscriptions.filter { $0.isPaymentWeek }.reduce(0) {
//        $0 + $1.price
//    }
//}


// Q2, (Q3 - Q1) Calculates how much is left to pay this month, excluding the current week
//    private var howMuchLeftToPayThisMonth: Double {
//        totalPayThisMonth - totalPayThisWeek
//    }
