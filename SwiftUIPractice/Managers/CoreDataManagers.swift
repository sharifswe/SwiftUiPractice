//
//  CoreDataManagers.swift
//  SwiftUIPractice
//
//  Created by Sharif Sharipov on 12/12/26.
//

import CoreData
import Foundation

class CoreDataManagers {

    private let persistentContainer: NSPersistentContainer
    static let shared = CoreDataManagers()

    init(inMemory: Bool = false) {
        self.persistentContainer = NSPersistentContainer(name: "BudgetModel")
        if inMemory {
            self.persistentContainer.persistentStoreDescriptions.first?.url = URL(fileURLWithPath: "/dev/null")
        }
        self.persistentContainer.loadPersistentStores { _, error in
            if let error {
                fatalError("Unable to initialize Core Data stack => \(error)")
            }
        }
        self.persistentContainer.viewContext.automaticallyMergesChangesFromParent = true
    }

    var viewContext: NSManagedObjectContext {
        persistentContainer.viewContext
    }

}
