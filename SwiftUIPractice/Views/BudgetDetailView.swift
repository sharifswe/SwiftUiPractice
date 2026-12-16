//
//  BudgetDetailView.swift
//  SwiftUIPractice
//
//  Created by Sharif Sharipov on 16/12/26.
//
import CoreData
import SwiftUI

struct BudgetDetailView: View {
    let budgetCategory: BudgetCategory
    @State private var title:String = ""
    @State private var total:String = ""
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(budgetCategory.title ?? "")
                .font(.title2.bold())
            HStack(spacing: 5){
                Text("Budget:")
                Text(budgetCategory.total, format: .currency(code: "USD"))
                    .font(.headline)
                    .foregroundStyle(.secondary)
            }
            Form{
                Section{
                    TextField("Title",text: $title)
                    TextField("Subtitle",text: $total)
                } header: {
                    Text("Add Transaction")
                }
                Button("Save Transaction"){}
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .navigationTitle(budgetCategory.title ?? "Detail")
    }
}

struct BudgetDetailView_Preview: PreviewProvider {
    static var previews: some View {
        let context = CoreDataManagers(inMemory: true).viewContext
        let category = BudgetCategory(context: context)
        category.title = "Groceries"
        category.total = 250
        return NavigationStack {
            BudgetDetailView(budgetCategory: category)
        }
        .environment(\.managedObjectContext, context)
    }
}
