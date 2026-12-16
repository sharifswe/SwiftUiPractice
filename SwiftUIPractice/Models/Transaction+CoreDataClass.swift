//
//  Transaction+CoreDataClass.swift
//  SwiftUIPractice
//
//  Created by Sharif Sharipov on 16/12/26.
//
import Foundation
import CoreData

@objc(Transaction)
public class Transaction: NSManagedObject {
    public override func awakeFromInsert() {
        super.awakeFromInsert()
        self.dataCreated = Date()
    }
}
