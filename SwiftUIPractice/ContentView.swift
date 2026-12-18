//
//  ContentView.swift
//  SwiftUIPractice
//
//  Created by Sharif on 27/11/26.
//

import CoreData
import SwiftUI
enum SheetAction: Identifiable {
    case add
    case edit(BudgetCategory)

    var id: String {
        switch self {
        case .add:
            return "add"
        case .edit(let category):
            return category.objectID.uriRepresentation().absoluteString
        }
    }
}

struct ContentView: View {
    @State private var sheetAction: SheetAction?
    @Environment(\.managedObjectContext) private var viewContext
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \BudgetCategory.dateCreated, ascending: true)],
        animation: .default
    )
    private var budgetCategoryResults: FetchedResults<BudgetCategory>

    var total: Double {
        budgetCategoryResults.reduce(0) { result, budgetCategory in
            result + budgetCategory.total
        }
    }

    private func editBudgetCategory(budgetCategory: BudgetCategory) {
        sheetAction = .edit(budgetCategory)
    }

    var body: some View {
        NavigationStack {
            BudgetListView(
                budgetCategoryResults: budgetCategoryResults,
                total: total,
                onEditBudgetCategory: editBudgetCategory
            )
            .navigationTitle("Budget")
            .sheet(item: $sheetAction) { action in
                switch action {
                case .add:
                    AddBudgetCategoryView()
                case .edit(let budgetCategory):
                    AddBudgetCategoryView(budgetCategory: budgetCategory)
                }
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Add Category") {
                        sheetAction = .add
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

