//
//  FutureList.swift
//  Y
//
// 
//

import SwiftUI
import SwiftData
import Observation

@Observable
class FutureCategory: Identifiable {
    var name: String
    var subscriptions: [FutureSubscription]
    
    init(name: String, subscriptions: [FutureSubscription]) {
        self.name = name
        self.subscriptions = subscriptions
    }
}

@Observable
class FutureSubscription: Identifiable {
    var name: String
    var nextPaymentDate: Date
    var periodicity: Int
    var price: Double
    var initialNextPaymentDate: Date
    
    func balance(date: Date) -> Double {
        var result = 0.0
        let topUpChunk = price / Double(periodicity)
        let monthsUntilNextPayment = getMonthsAmount(from: date, to: nextPaymentDate)
        if monthsUntilNextPayment <= periodicity {
            result = Double(periodicity - monthsUntilNextPayment) * topUpChunk
        }
        return result
    }
    
    func isPaymentMonth(date: Date) -> Bool {
        nextPaymentDate.isSameMonth(date)
    }
    
    init(name: String, nextPaymentDate: Date, periodicity: Int, price: Double, initialNextPaymentDate: Date) {
        self.name = name
        self.nextPaymentDate = nextPaymentDate
        self.periodicity = periodicity
        self.price = price
        self.initialNextPaymentDate = nextPaymentDate
    }
    
    func updateNextPaymentDate(date: Date) {
        var tempDate = initialNextPaymentDate
        
        while tempDate < date {
            tempDate = tempDate.addMonths(periodicity)
        }
        
        nextPaymentDate = tempDate
    }
}

struct FutureList: View {
    let selectedDate: Date
    
    @Query(sort: \SubscriptionModel.nextPaymentDate) private var subscriptions: [SubscriptionModel]
    @Query(sort: \CategoryModel.sortOrder) private var categories: [CategoryModel]
    @State private var futureSubscriptions: [FutureSubscription] = []
    @State private var futureCategories: [FutureCategory] = []
    
    var totalPayThisMonth: Double {
        futureSubscriptions.reduce(0) { result, subscription in
            subscription.isPaymentMonth(date: selectedDate) ? result + subscription.price : result
        }
    }
    
    var keepForLater: Double {
        var result: Double = 0
        for subscription in futureSubscriptions {
            if !subscription.isPaymentMonth(date: selectedDate) {
                result += subscription.balance(date: selectedDate)
            }
        }
        return result
    }
    
    var totalBalance: Double {
        totalPayThisMonth + keepForLater
    }
    
    var body: some View {
        NavigationStack {
            List {
                Section {
                    Text("Pay this month, total: \(totalPayThisMonth.formatted(.number.precision(.fractionLength(2))))")
                    
                    Text("Keep for later: \(keepForLater.formatted(.number.precision(.fractionLength(2))))")
                    
                    Text("Total balance: \(totalBalance.formatted(.number.precision(.fractionLength(2))))")
                }
                
                ForEach(futureCategories) { category in
                    Section(category.name) {
                        ForEach(category.subscriptions) { subscription in
                            FutureSubscriptionRow(subscription: subscription, selectedDate: selectedDate.monthStart())
                        }
                    }
                }
                
            }
        }
        .onChange(of: selectedDate, { oldValue, newValue in
            updateAllNextPaymentDates()
        })
        .onAppear() {
            futureCategories = categories.map { category in
                let futureSubs = category.subscriptions.map { subscription in
                    FutureSubscription(
                        name: subscription.title,
                        nextPaymentDate: subscription.nextPaymentDate,
                        periodicity: subscription.periodicity,
                        price: subscription.price,
                        initialNextPaymentDate: subscription.nextPaymentDate
                    )
                }
                return FutureCategory(name: category.name, subscriptions: futureSubs)
            }
            futureSubscriptions = futureCategories.flatMap { $0.subscriptions }
            updateAllNextPaymentDates()
        }
    }
    
    func updateAllNextPaymentDates() {
        for subscription in futureSubscriptions {
            subscription.updateNextPaymentDate(date: selectedDate.monthStart())
        }
    }
}


struct FutureSubscriptionRow: View {
    let currencyCode = Locale.current.currency?.identifier ?? "USD"
    let subscription: FutureSubscription
    let selectedDate: Date
    
    var futureBalance: Double {
        var result = 0.0
        let topUpChunk = subscription.price / Double(subscription.periodicity)
        let monthsUntilNextPayment = getMonthsAmount(from: selectedDate, to: subscription.nextPaymentDate)
        if monthsUntilNextPayment <= subscription.periodicity {
            result = Double(subscription.periodicity - monthsUntilNextPayment) * topUpChunk
        }
        return result
    }
    
    var body: some View {
        HStack {
            Text(subscription.name)
            Spacer()
            Text(subscription.nextPaymentDate.formatted(.dateTime.day().month()))
                .foregroundStyle(.secondary)
            HStack(spacing: 4) {
                Text(futureBalance.formatted(.number.precision(.fractionLength(2))))
                Text("/")
                    .foregroundStyle(.secondary)
                Text("\(subscription.price.formatted()) \(currencyCode)")
            }
        }
    }
}
