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

    private func deleteCategories(at offsets: IndexSet) {
        for index in offsets {
            viewContext.delete(budgetCategoryResults[index])
        }
        do {
            try viewContext.save()
        } catch {
            print("Failed to delete budget category: \(error.localizedDescription)")
        }
    }

    var body: some View {
        NavigationStack {
            List {
                ForEach(budgetCategoryResults) { budgetCategory in
                    HStack {
                        Text(budgetCategory.title ?? "")
                        Spacer()
                        Text(budgetCategory.total, format: .currency(code: "USD"))
                            .foregroundStyle(.secondary)
                    }
                }
                .onDelete(perform: deleteCategories)
            }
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

