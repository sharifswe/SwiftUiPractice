//
//  ContentView.swift
//  SwiftUIPractice
//
//  Created by Sharif on 27/11/26.
//

import CoreData
import SwiftUI
import Combine

final class ContentViewModel: ObservableObject {

    @Published var value: Int = 0

    private var cancellable: AnyCancellable?

    init(value: Int = 0) {
        self.value = value

        cancellable = Timer.publish(
            every: 1.0,
            on: .main,
            in: .common
        )
        .autoconnect()
        .sink { [weak self] _ in
            self?.value += 1
        }
       // cancellable?.cancel()
    }
}
struct ContentView: View {
   @StateObject private var vm = ContentViewModel()
    var body: some View {
        VStack{
            Text("\(vm.value)").font(.largeTitle)
        }.padding()
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
           
    }
}

