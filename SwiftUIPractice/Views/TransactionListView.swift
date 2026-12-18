//
//  TransactionListView.swift
//  SwiftUIPractice
//
//  Created by Sharif Sharipov on 17/12/26.
//
import SwiftUI
import CoreData

struct TransactionListView: View {

    @FetchRequest var transactions: FetchedResults<Transaction>

    let onDeleteTransaction: (Transaction) -> Void

    init(request: NSFetchRequest<Transaction>, onDeleteTransaction: @escaping (Transaction) -> Void) {
        _transactions = FetchRequest(fetchRequest: request)
        self.onDeleteTransaction = onDeleteTransaction
    }

    var body: some View {
        if transactions.isEmpty {
            Text("No transactions.")
                .foregroundStyle(.secondary)
                .frame(maxWidth: .infinity, alignment: .center)
            Spacer()
        } else {
            List {
                ForEach(transactions) { transaction in
                    HStack {
                        Text(transaction.title ?? "")
                        Spacer()
                        Text(transaction.total, format: .currency(code: "USD"))
                    }
                }
                .onDelete { offsets in
                    offsets.map { transactions[$0] }.forEach(onDeleteTransaction)
                }
            }
        }
    }
}
