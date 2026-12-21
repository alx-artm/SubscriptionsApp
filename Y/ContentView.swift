//
//  ContentView.swift
//  Y
//
//  Created by Alex on 20.03.25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @State private var selectedDate: Date = Date().monthStart()
    
    var body: some View {
        TabView {
            Tab("Current month", systemImage: "circle") {
                SubscriptionList()
            }
            Tab("Future", systemImage: "square") {
                DatePicker("Date", selection: $selectedDate, in: Date()...Date.distantFuture, displayedComponents: .date)
                    .padding(.horizontal, 32)
                FutureList(selectedDate: selectedDate)
            }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(SampleData.shared.modelContainer)
}
