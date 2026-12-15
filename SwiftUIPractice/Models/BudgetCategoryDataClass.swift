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
}
