//
//  BudgetListView.swift
//  SwiftUIPractice
//
//  Created by Sharif Sharipov on 15/12/26.
//
import CoreData
import SwiftUI

struct BudgetListView: View {
    @Environment(\.managedObjectContext) private var viewContext
    let budgetCategoryResults: FetchedResults<BudgetCategory>
    let total: Double
    let onEditBudgetCategory:(BudgetCategory)-> Void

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
        List {
            if !budgetCategoryResults.isEmpty {
                Section {
                    ForEach(budgetCategoryResults) { budgetCategoryResult in
                        NavigationLink(value: budgetCategoryResult) {
                            BudgetCategoryRowView(budgetCategory: budgetCategoryResult)
                        }
                        .contentShape(Rectangle())
                        .onLongPressGesture {
                            onEditBudgetCategory(budgetCategoryResult)
                        }
                    }
                    .onDelete(perform: deleteCategories)
                } header: {
                    Text(total, format: .currency(code: "USD"))
                        .font(.title3.bold())
                        .foregroundStyle(.primary)
                        .frame(maxWidth: .infinity, alignment: .center)
                }
            } else {
                Text("No budget categories exist.")
            }
        }
        .listStyle(.plain)
        .navigationDestination(for: BudgetCategory.self) { budgetCategory in
            BudgetDetailView(budgetCategory: budgetCategory)
        }
    }
}

private struct BudgetCategoryRowView: View {
    @ObservedObject var budgetCategory: BudgetCategory

    var body: some View {
        HStack {
            Text(budgetCategory.title ?? "")
            Spacer()
            VStack(alignment: .trailing, spacing: 5) {
                Text(budgetCategory.total, format: .currency(code: "USD"))
                    .foregroundStyle(.secondary)
                HStack(spacing: 4) {
                    Text(budgetCategory.overSpent ? "Overspent" : "Remaining")
                    Text(budgetCategory.remainingBudgetTotal, format: .currency(code: "USD"))
                }
                .font(.caption.bold())
                .foregroundStyle(budgetCategory.overSpent ? .red : .green)
            }
        }
    }
}
