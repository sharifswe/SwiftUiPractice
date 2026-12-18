//
//  AddBudgetCategoryView.swift
//  SwiftUIPractice
//
//  Created by Sharif Sharipov on 12/12/26.
//

import CoreData
import SwiftUI

struct AddBudgetCategoryView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @Environment(\.dismiss) private var dismiss

    private var budgetCategory: BudgetCategory?

    @State private var title: String = ""
    @State private var total: Double = 100
    @State private var messages: [String] = []

    init(budgetCategory: BudgetCategory? = nil) {
        self.budgetCategory = budgetCategory
    }

    private func validateForm() -> Bool {
        messages.removeAll()
        if title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            messages.append("Title is required.")
        }
        if total <= 0 {
            messages.append("Total should be greater than 0.")
        }
        return messages.isEmpty
    }

    private func saveOrUpdate() {
        let category = budgetCategory ?? BudgetCategory(context: viewContext)
        category.title = title.trimmingCharacters(in: .whitespacesAndNewlines)
        category.total = total

        do {
            try viewContext.save()
            dismiss()
        } catch {
            messages = ["Unable to save category: \(error.localizedDescription)"]
        }
    }

    var body: some View {
        NavigationStack {
            Form {
                TextField("Title", text: $title)
                Slider(value: $total, in: 0...500, step: 50) {
                    Text("Total")
                } minimumValueLabel: {
                    Text("$0")
                } maximumValueLabel: {
                    Text("$500")
                }
                Text(total, format: .currency(code: "USD"))
                    .frame(maxWidth: .infinity, alignment: .leading)

                if !messages.isEmpty {
                    Section {
                        ForEach(messages, id: \.self) { message in
                            Text(message)
                                .foregroundStyle(.red)
                        }
                    }
                }
            }
            .onAppear {
                if let budgetCategory {
                    title = budgetCategory.title ?? ""
                    total = budgetCategory.total
                }
            }
            .navigationTitle(budgetCategory == nil ? "Add Category" : "Edit Category")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        if validateForm() {
                            saveOrUpdate()
                        }
                    }
                }
            }
        }
    }
}

struct AddBudgetCategory_Previews: PreviewProvider {
    static var previews: some View {
        AddBudgetCategoryView()
            .environment(\.managedObjectContext, CoreDataManagers(inMemory: true).viewContext)
    }
}
