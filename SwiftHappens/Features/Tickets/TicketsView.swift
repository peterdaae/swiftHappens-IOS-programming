//
//  TicketsView.swift
//  SwiftHappens
//
//  Created by Peter Daae on 31/08/2026.
//
import SwiftUI

struct TicketsView: View {
    
    private let adultPrice = 44.0
    private let kidsPrice = 22.0
    private let studentPrice = 26.0
    private let honnorPrice = 28.0
    private let militaryPrice = 26.0 //TODO: - FIKS BILLETT
    
    @State private var adults: Int = 0
    @State private var kids: Int = 0
    @State private var students: Int = 0
    @State private var honnor: Int = 0
    @State private var military: Int = 0 //TODO: - FIKS BILLETT
    
    private func calculatePrice() -> Double {
        
        let adultTotal = Double(adults) * adultPrice
        let kidsTotal = Double(kids) * kidsPrice
        let studentTotal = Double(students) * studentPrice
        let honnorTotal = Double(honnor) * honnorPrice
        let militaryTotal = Double(military) * militaryPrice
        
        let sum = adultTotal + kidsTotal + studentTotal + honnorTotal + militaryTotal
        
        if isEligibleForDiscount() {
            return sum * 0.66
        }
        
        return sum
    }
    
    private func isEligibleForDiscount() -> Bool {
        return adults + students > 0 && kids > 0
    }
    
    var body: some View {
        
        VStack{
            
            ScrollView{
                
                VStack(spacing: 20) {
                    
                    // MARK: - Adult Tickets
                    
                    HStack{
                        Button {
                            adults += 1
                        } label: {
                            HStack{
                                Text("\(adults)")
                                    .font(.system(size: 40))
                                    .fontWeight(.light)
                                    .frame(width: 40)
                                    .lineLimit(1) //holder seg på en linje
                                    .minimumScaleFactor(0.75) // blir ikke ...
                                
                                
                                Image(systemName:
                                        "figure.stand")
                                .font(.largeTitle)
                                .fontWeight(.ultraLight)
                                
                                VStack(alignment:
                                        .leading) {
                                            
                                            Text("VOKSEN")
                                                .font(.caption)
                                                .fontWeight(.bold)
                                                .font(.title)
                                            Text(adultPrice, format:
                                                    .currency(code: "NOK"))
                                        }
                            }
                            .foregroundStyle(.white)
                        }
                        
                        Spacer()
                        Divider()
                            .background(.white.opacity(0.5))
                        
                        Button("-") {
                            adults -= 1
                        }
                        //Condition if adults == 0 disable button
                        .disabled(adults == 0)
                        .tint(.white.opacity(0.5))
                        .font(.largeTitle)
                        .padding()
                    }
                    .frame(height:80)
                    .padding()
                    
                    Divider()
                        .background(.white.opacity(0.5))
                    
                    // MARK: - Kids Tickets
                    
                    HStack{
                        Button {
                            kids += 1
                        } label: {
                            HStack{
                                Text("\(kids)")
                                    .font(.system(size: 40))
                                    .fontWeight(.light)
                                    .frame(width: 40)
                                    .lineLimit(1) //holder seg på en linje
                                    .minimumScaleFactor(0.75) // blir ikke ...
                                
                                
                                Image(systemName:
                                        "figure.stand")
                                .font(.largeTitle)
                                .fontWeight(.ultraLight)
                                
                                VStack(alignment:
                                        .leading) {
                                            
                                            Text("BARN")
                                                .font(.caption)
                                                .fontWeight(.bold)
                                                .font(.title)
                                            Text(kidsPrice, format:
                                                    .currency(code: "NOK"))
                                        }
                            }
                            .foregroundStyle(.white)
                        }
                        
                        Spacer()
                        Divider()
                            .background(.white.opacity(0.5))
                        
                        Button("-") {
                            kids -= 1
                        }
                        //Condition if adults == 0 disable button
                        .disabled(kids == 0)
                        .tint(.white.opacity(0.5))
                        .font(.largeTitle)
                        .padding()
                    }
                    .frame(height:80)
                    .padding()
                    
                    Divider()
                        .background(.white.opacity(0.5))
                    
                    // MARK: - Student Tickets
                    
                    HStack{
                        Button {
                            students += 1
                        } label: {
                            HStack{
                                Text("\(students)")
                                    .font(.system(size: 40))
                                    .fontWeight(.light)
                                    .frame(width: 40)
                                    .lineLimit(1) //holder seg på en linje
                                    .minimumScaleFactor(0.75) // blir ikke ...
                                
                                
                                Image(systemName:
                                        "figure.stand")
                                .font(.largeTitle)
                                .fontWeight(.ultraLight)
                                
                                VStack(alignment:
                                        .leading) {
                                            
                                            Text("STUDENT")
                                                .font(.caption)
                                                .fontWeight(.bold)
                                                .font(.title)
                                            Text(studentPrice, format:
                                                    .currency(code: "NOK"))
                                        }
                            }
                            .foregroundStyle(.white)
                        }
                        
                        Spacer()
                        Divider()
                            .background(.white.opacity(0.5))
                        
                        Button("-") {
                            students -= 1
                        }
                        //Condition if adults == 0 disable button
                        .disabled(students == 0)
                        .tint(.white.opacity(0.5))
                        .font(.largeTitle)
                        .padding()
                    }
                    .frame(height:80)
                    .padding()
                    
                    Divider()
                        .background(.white.opacity(0.5))
                    
                    //MARK: - Honnør Tickets
                    
                    HStack{
                        Button {
                            honnor += 1
                        } label: {
                            HStack{
                                Text("\(honnor)")
                                    .font(.system(size: 40))
                                    .fontWeight(.light)
                                    .frame(width: 40)
                                    .lineLimit(1) //holder seg på en linje
                                    .minimumScaleFactor(0.75) // blir ikke ...
                                
                                
                                Image(systemName:
                                        "figure.stand")
                                .font(.largeTitle)
                                .fontWeight(.ultraLight)
                                
                                VStack(alignment:
                                        .leading) {
                                            
                                            Text("HONNØR")
                                                .font(.caption)
                                                .fontWeight(.bold)
                                                .font(.title)
                                            Text(honnorPrice, format:
                                                    .currency(code: "NOK"))
                                        }
                            }
                            .foregroundStyle(.white)
                        }
                        
                        Spacer()
                        Divider()
                            .background(.white.opacity(0.5))
                        
                        Button("-") {
                            honnor -= 1
                        }
                        //Condition if adults == 0 disable button
                        .disabled(honnor == 0)
                        .tint(.white.opacity(0.5))
                        .font(.largeTitle)
                        .padding()
                    }
                    .frame(height:80)
                    .padding()
                    
                    Spacer()
                    
                }
                .padding()

            }
            //MARK: - Payment Section
            
            VStack(spacing: 12){
                
                Text("BETAL MED VIPPS")
                    .font(.footnote)
                
                HStack{
                    Text("Kjøp billett")
                        .font(.title2)
                        .fontWeight(.semibold)
                    Text(calculatePrice(), format:
                            .currency(code: "NOK"))
                }
                
                if isEligibleForDiscount(){
                    Text("33,33% familierabatt")
                }
                else {
                    Text("Ingen rabatt")
                }
            }
            .foregroundStyle(.white)
            .padding(25)
            .lineLimit(1)
            .frame(maxWidth: .infinity) //tar hel bredde med .infinity
            .background(Color(hex: 0xcd4629))
            
        }
        .background(.black).opacity(0.8)
        .navigationTitle("Kjøp enkeltbillett")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    TicketsView()
}
