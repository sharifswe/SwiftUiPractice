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
                            HStack {
                                Text(budgetCategoryResult.title ?? "")
                                Spacer()
                                VStack(alignment: .trailing, spacing: 5){
                                    Text(budgetCategoryResult.total, format: .currency(code: "USD"))
                                        .foregroundStyle(.secondary)
                                    Text("\(budgetCategoryResult.overSpent ? "Overspent":"Reamining") \(Text(budgetCategoryResult.remainingBudgetTotal as NSNumber,formatter: NumberFormatter.currency(code: "USD")))").frame(maxWidth: .infinity,alignment: .trailing).fontWeight(.bold).foregroundColor(budgetCategoryResult.overSpent ? .red : .green)}
                            
                           
                            }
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
        }.listStyle(.plain)
        .navigationDestination(for: BudgetCategory.self) { budgetCategory in
            BudgetDetailView(budgetCategory: budgetCategory)
        }
    }
}
