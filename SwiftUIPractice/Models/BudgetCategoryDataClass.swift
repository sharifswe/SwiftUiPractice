//
//  BudgetCategoryDataClass.swift
//  SwiftUIPractice
//
//  Created by Sharif Sharipov on 12/12/26.
//
import Foundation
import CoreData
@objc(BudgetCategory)
public class BudgetCategory: NSManagedObject{
    public override func awakeFromInsert() {
        super.awakeFromInsert()
        self.dateCreated = Date()
    }
    var overSpent: Bool {
        remainingBudgetTotal < 0
    }

    var transactionsTotal: Double {
        transactionsArray.reduce(0) { result, transaction in
            result + transaction.total
        }
    }

    var remainingBudgetTotal: Double {
        self.total - transactionsTotal
    }

    private var transactionsArray: [Transaction] {
        guard let transactions else { return [] }
        let allTransactions = (transactions.allObjects as? [Transaction]) ?? []
        return allTransactions.sorted { t1, t2 in
            (t1.dataCreated ?? .distantPast) > (t2.dataCreated ?? .distantPast)
        }
    }

    static func transactionsByCategoryRequest(_ budgetCategory: BudgetCategory) -> NSFetchRequest<Transaction> {
        let request = Transaction.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(key: "dataCreated", ascending: false)]
        request.predicate = NSPredicate(format: "category = %@", budgetCategory)
        return request
    }
    
}
