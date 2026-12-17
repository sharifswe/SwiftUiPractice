//
//  BudgetSummaryView.swift
//  SwiftUIPractice
//
//  Created by Sharif Sharipov on 17/12/26.
//
import SwiftUI
struct BudgetSummaryView: View {
   @ObservedObject var budgetCategory: BudgetCategory //  @ObservedObject change state view
    var body: some View {
        VStack{
            Text("\(budgetCategory.overSpent ? "Overspent":"Reamining") \(Text(budgetCategory.remainingBudgetTotal as NSNumber,formatter: NumberFormatter.currency(code: "USD")))").frame(maxWidth: .infinity).fontWeight(.bold).foregroundColor(budgetCategory.overSpent ? .red : .green)
        }
    }
}
