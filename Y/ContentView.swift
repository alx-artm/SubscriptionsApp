//
//  ContentView.swift
//  Y
//
//  Created by Alex on 20.03.25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @State private var selectedDate: Date = setDate(2025, 8, 1)
    
    var body: some View {
        TabView {
            Tab("Current month", systemImage: "circle") {
                SubscriptionList()
            }
            Tab("Future", systemImage: "square") {
                HStack {
                    ForEach(1...6, id: \.self) { month in
                        Button("\(month)") {
                            selectedDate = setDate(2025, month, 1)
                        }
                    }
                    .buttonStyle(.bordered)
                }
                HStack {
                    ForEach(7...12, id: \.self) { month in
                        Button("\(month)") {
                            selectedDate = setDate(2025, month, 1)
                        }
                    }
                    .buttonStyle(.bordered)
                }
                DatePicker("Date", selection: $selectedDate, displayedComponents: .date)
                    .padding()
                FutureList(selectedDate: selectedDate)
            }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(SampleData.shared.modelContainer)
}
