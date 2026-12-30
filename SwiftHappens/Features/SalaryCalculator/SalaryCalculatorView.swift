//
//  SalaryCalculatorView.swift
//  SwiftHappens
//
//  Created by Peter Daae on 31/08/2026.
//

import SwiftUI

struct SalaryCalculatorView: View {
    @State private var hoursAmount: Double = 0
    
    private let rate = 262.16
    
    private func calculateHours() -> Double {
        return hoursAmount * rate
    }
    
    var body: some View {
        
        VStack(spacing:20){
            
            HStack{
                Button("+"){
                    hoursAmount += 1
                }
                .foregroundStyle(.white)
                
                
                Button("-") {
                    hoursAmount -= 1
                }
                .disabled(hoursAmount == 0)
                .tint(.white.opacity(0.5))
                
            }
            .foregroundStyle(.white)
            .font(.largeTitle)
                
            HStack(spacing:10){
                Text("Pay:")
                Text(calculateHours(), format:
                        .currency(code: "NOK"))
            }
            .font(.title)
            .foregroundStyle(.white)
            
            HStack{
                Text("Hours: ")
                Text(hoursAmount, format: .number)
            }
            .font(.title2)
            .foregroundStyle(.white)
            
        }
        .font(.title2)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.brown)
        .navigationTitle("Salary Calculator")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    SalaryCalculatorView()
}
