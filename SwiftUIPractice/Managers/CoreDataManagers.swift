import CoreData
//
//  CoreDataManagers.swift
//  SwiftUIPractice
//
//  Created by Sharif Sharipov on 12/12/26.
//
import Foundation

class CoreDataManagers {

    private var persistentContainer: NSPersistentContainer
    static let shared = CoreDataManagers(
        persistentContainer: NSPersistentContainer()
    )
    private init(persistentContainer: NSPersistentContainer) {
        self.persistentContainer = NSPersistentContainer(name: "BudgetModel")
        persistentContainer.loadPersistentStores {
            description,
            error in
            if let error {
                fatalError("Unable to initialize Core Data stack => \(error) ")
            }
        }
    }
    var viewContext: NSManagedObjectContext {
        persistentContainer.viewContext
    }

}
