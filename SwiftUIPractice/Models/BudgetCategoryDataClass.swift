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

    var trasanctionsTotal:Double{
        tranactionsArray.reduce(0){
            result,transaction in result + transaction.total
        }
    }
    var remainingBudgetTotal: Double{
        self.total - trasanctionsTotal
    }
    private var tranactionsArray: [Transaction ]{
        guard let transactions = transactions else {return []}
        let alltransactions = (transactions.allObjects as? [Transaction]) ?? []
        return alltransactions.sorted{t1, t2 in t1.dataCreated! > t2.dataCreated!}
    }
    static func transactionsByCategoryRequest(_ budgetCategory:BudgetCategory ) ->NSFetchRequest<Transaction>{
        let request = Transaction.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(key:"dataCreated",ascending: false)]
        request.predicate = NSPredicate(format: "category = %@",budgetCategory)
        return request
    }
    
}
