//
//  ContentView.swift
//  SwiftUIPractice
//
//  Created by Sharif on 27/11/26.
//

import CoreData
import SwiftUI

struct ContentView: View {
    @State private var isPresented: Bool = false
    @Environment(\.managedObjectContext) private var viewContext
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \BudgetCategory.dateCreated, ascending: true)],
        animation: .default
    )
    private var budgetCategoryResults: FetchedResults<BudgetCategory>
    var total: Double{
        budgetCategoryResults.reduce(0){
            result,budgetcategory in return result + budgetcategory.total
        }
    }

    var body: some View {
        NavigationStack {
            BudgetListView(budgetCategoryResults: budgetCategoryResults, total: total)
                .navigationTitle("Budget")
                .sheet(isPresented: $isPresented) {
                    AddBudgetCategoryView()
                }
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button("Add Category") {
                            isPresented = true
                        }
                    }
                }
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
            .environment(\.managedObjectContext, CoreDataManagers(inMemory: true).viewContext)
    }
}

