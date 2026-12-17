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
    @Environment(\.managedObjectContext) private var viewContext
    @State private var title:String = ""
    @State private var total:String = ""
    var isFormValid: Bool {
        guard let totalAsDouble = Double(total) else {return false }
        return !title.isEmpty && totalAsDouble > 0
    }
    private func saveTransaction(){
        do {
            let transaction = Transaction(context: viewContext)
            transaction.title = title
            transaction.total = Double(total)!
            budgetCategory.addToTransactions(transaction)
            try  viewContext.save()
        } catch {
            print(error)
        }
        
    } 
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
                HStack{
                    Spacer()
                    Button("Save Transaction"){
                        saveTransaction()
                    }.disabled(!isFormValid)
                    Spacer()
                }
            }
            // Display the summary of the budget category
             BudgetSummaryView(budgetCategory: budgetCategory)
            // Display the transaction
            TransactionListView(request: BudgetCategory.transactionsByCategoryRequest(budgetCategory))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        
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
