//
//  AddView.swift
//  iExpense
//
//  Created by Michał Kurczak on 03/09/2025.
//

import SwiftUI

struct AddView: View {
    @Environment(\.dismiss) var dismiss
    
    @State private var name = ""
    @State private var type = "Personal"
    @State private var amount = 0.0
    
    var expenses: Expenses
    
    let types = ["Business", "Personal"]
    
    var body: some View {
        NavigationStack{
            Form{
                TextField("Name", text: $name)
               
                Picker("Type", selection: $type){
                    ForEach(types, id: \.self){
                        Text($0)
                    }
                }
                
                TextField("Amount", value: $amount, format: .currency(code: "PLN")).keyboardType(.decimalPad)
                
            }.navigationTitle("Add new expense")
                .toolbar{
                    Button("Save"){
                        addExpense()
                    }
                }
        }
    }
    
    func addExpense(){
        let expense = ExpenseItem(
            name: name, type: type, amount: amount
        )
        expenses.items.append(expense)
        dismiss()
    }
}

#Preview {
    AddView(
        expenses: Expenses()
    )
}
