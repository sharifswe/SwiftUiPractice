//
//  BudgetSummaryView.swift
//  SwiftUIPractice
//
//  Created by Sharif Sharipov on 17/12/26.
//
import SwiftUI
struct BudgetSummaryView: View {
    @ObservedObject var budgetCategory: BudgetCategory

    var body: some View {
        VStack {
            HStack(spacing: 4) {
                Text(budgetCategory.overSpent ? "Overspent" : "Remaining")
                Text(budgetCategory.remainingBudgetTotal, format: .currency(code: "USD"))
            }
            .frame(maxWidth: .infinity)
            .fontWeight(.bold)
            .foregroundStyle(budgetCategory.overSpent ? .red : .green)
        }
    }
}
