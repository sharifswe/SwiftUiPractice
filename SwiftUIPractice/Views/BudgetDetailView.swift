//
//  BudgetDetailView.swift
//  SwiftUIPractice
//
//  Created by Sharif Sharipov on 16/12/26.
//
import CoreData
import SwiftUI

struct BudgetDetailView: View {
    @ObservedObject var budgetCategory: BudgetCategory
    @Environment(\.managedObjectContext) private var viewContext
    @State private var title: String = ""
    @State private var total: String = ""

    private var isFormValid: Bool {
        guard let totalAsDouble = Double(total) else { return false }
        return !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && totalAsDouble > 0
    }

    private func saveTransaction() {
        guard let totalAsDouble = Double(total) else { return }
        do {
            let transaction = Transaction(context: viewContext)
            transaction.title = title.trimmingCharacters(in: .whitespacesAndNewlines)
            transaction.total = totalAsDouble
            budgetCategory.addToTransactions(transaction)
            try viewContext.save()
            title = ""
            total = ""
        } catch {
            print(error)
        }
    }

    private func deleteTransaction(_ transaction: Transaction) {
        viewContext.delete(transaction)
        do {
            try viewContext.save()
        } catch {
            print(error)
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(budgetCategory.title ?? "")
                .font(.title2.bold())
            HStack(spacing: 5) {
                Text("Budget:")
                Text(budgetCategory.total, format: .currency(code: "USD"))
                    .font(.headline)
                    .foregroundStyle(.secondary)
            }
            Form {
                Section {
                    TextField("Title", text: $title)
                    TextField("Amount", text: $total)
                        .keyboardType(.decimalPad)
                } header: {
                    Text("Add Transaction")
                }
                HStack {
                    Spacer()
                    Button("Save Transaction") {
                        saveTransaction()
                    }
                    .disabled(!isFormValid)
                    .buttonStyle(.bordered)
                    Spacer()
                }
            }
            BudgetSummaryView(budgetCategory: budgetCategory)
            TransactionListView(
                request: BudgetCategory.transactionsByCategoryRequest(budgetCategory),
                onDeleteTransaction: deleteTransaction
            )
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
