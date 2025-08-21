//
//  SampleData.swift
//  Y
//
// 
//

import SwiftUI
import SwiftData

@MainActor
class SampleData {
    static let shared = SampleData()
    
    let modelContainer: ModelContainer
    
    var modelContext: ModelContext {
        modelContainer.mainContext
    }

    private init() {
        let schema = Schema([
            SubscriptionModel.self,
            CategoryModel.self
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: true)
        
        do {
            modelContainer = try ModelContainer(for: schema, configurations: [modelConfiguration])
            
            insertSampleData()
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }
    
    func insertSampleData() {
        for category in CategoryModel.sampleData {
            modelContext.insert(category)
        }
        
        for subscription in SubscriptionModel.sampleData {
            modelContext.insert(subscription)
        }
        
        SubscriptionModel.sampleData[0].category = CategoryModel.sampleData[0]
        SubscriptionModel.sampleData[1].category = CategoryModel.sampleData[0]
        SubscriptionModel.sampleData[2].category = CategoryModel.sampleData[0]
        SubscriptionModel.sampleData[3].category = CategoryModel.sampleData[0]
        SubscriptionModel.sampleData[4].category = CategoryModel.sampleData[1]
        SubscriptionModel.sampleData[5].category = CategoryModel.sampleData[1]
        SubscriptionModel.sampleData[6].category = CategoryModel.sampleData[1]
        SubscriptionModel.sampleData[7].category = CategoryModel.sampleData[1]
        SubscriptionModel.sampleData[8].category = CategoryModel.sampleData[1]
        SubscriptionModel.sampleData[9].category = CategoryModel.sampleData[1]
        SubscriptionModel.sampleData[10].category = CategoryModel.sampleData[2]
        SubscriptionModel.sampleData[11].category = CategoryModel.sampleData[2]
        SubscriptionModel.sampleData[12].category = CategoryModel.sampleData[2]
        SubscriptionModel.sampleData[13].category = CategoryModel.sampleData[2]
        SubscriptionModel.sampleData[14].category = CategoryModel.sampleData[2]
        SubscriptionModel.sampleData[15].category = CategoryModel.sampleData[3]
        SubscriptionModel.sampleData[16].category = CategoryModel.sampleData[3]
        SubscriptionModel.sampleData[17].category = CategoryModel.sampleData[3]
        SubscriptionModel.sampleData[18].category = CategoryModel.sampleData[3]
        SubscriptionModel.sampleData[19].category = CategoryModel.sampleData[4]
        SubscriptionModel.sampleData[20].category = CategoryModel.sampleData[4]
        SubscriptionModel.sampleData[21].category = CategoryModel.sampleData[5]
        
        
        do {
            try modelContext.save()
        } catch {
            print("Sample data context failed to save.")
        }
    }
}
