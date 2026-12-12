//
//  SwiftUIPracticeApp.swift
//  SwiftUIPractice
//
//  Created by Sharif on 27/11/26.
//

import SwiftUI

@main
struct SwiftUIPracticeApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView().environment(\.managedObjectContext,CoreDataManagers.shared.viewContext)
        }
    }
}
