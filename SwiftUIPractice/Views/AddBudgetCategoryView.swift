//
//  AddBudgetCategoryView.swift
//  SwiftUIPractice
//
//  Created by Sharif Sharipov on 12/12/26.
//

import SwiftUI
struct AddBudgetCategoryView:View {
    @Environment(\.managedObjectContext) private var viewContext
    @State private var title: String = ""
    @State private var total: Double = 100
    @State private var messages:[String] = []
    var isFormValid:Bool {
        if title.isEmpty{
            messages.append("Title required bolajon!")
        }
        if total <= 0 {
            messages.append("Total should be greater than 1")
        }
        return messages.count == 0
    }
    func seve (){
        
    }
    var body: some View {
        VStack{
            NavigationStack{
                Form{
                    TextField("Title",text:$title)
                    Slider(value: $total,in:0...500,step: 50){
                       Text("Total")
                    } minimumValueLabel:{
                        Text("$0")
                    }maximumValueLabel: {
                        Text("$500")
                    }
                    Text(total as NSNumber,formatter: NumberFormatter.currency(code: "usd")).frame(maxWidth: .infinity,alignment: .leading)
                }.toolbar{
                    ToolbarItem(placement: .navigationBarLeading){
                        Button("Cancel"){
                            
                        }
                    }
                    ToolbarItem(placement: .navigationBarTrailing){
                        Button("Save"){
                            if isFormValid{
                                seve()
                            }
                        }
                    }

                }
            }
        }
    }
}

struct AddBudgetCategory_Previews:PreviewProvider{
    static var previews: some View{
        AddBudgetCategoryView()
    }
}
