//
//  SwiftUIPracticeApp.swift
//  SwiftUIPractice
//
//  Created by Sharif on 27/11/26.
//

import SwiftUI
import Combine

@main
struct SwiftUIPracticeApp: App {

    private var cancellables = Set<AnyCancellable>() //Combine'dagi subscription'larni saqlab turish uchun kerak.

    init() {
        NotificationCenter.default
            .publisher(for: UIDevice.orientationDidChangeNotification)
            .sink { _ in
                let currentOrientation = UIDevice.current.orientation
                print(currentOrientation)
            }
            .store(in: &cancellables)
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
