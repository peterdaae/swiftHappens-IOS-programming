//
//  Untitled.swift
//  SwiftHappens
//
//  Created by Peter Daae on 25/08/2026.
//

import SwiftUI

struct ProfileView: View {
    
    //  MARK: - Personlig informasjon
    
    // var er mutable og kan endres
    // let er konstant immutable
    let name: String = "Peter Daae"
    let jobTitle: String = "Student og kommende iOS-utvikler"
    let age: Int = 28
    let city: String = "Bergen"
    let email: String = "peterhorndaae@gmail.com"
    let phone: String = "+47 000 00 000"
    let linkedIn: String = "https://www.linkedin.com/in/peterdaae/"
    
    // riktig måte e-mail
    let emailLink: URL = URL(string: "mailto:peterhorndaae@gmail.com")!
    
    // riktig måte telefonnummer
    let phoneLink: URL = URL(string: "tel:+4700000000")!
    
    // riktig måte link
    let linkedInLink: URL = URL(string: "https://www.linkedin.com/in/peterdaae/")!
    
    // lengre tekster, avsnitt osv.
    let summary: String = """
        Engasjert utviklerstudent som like å kombinere 
        teknologi, design og problemløsning. Jeg elsker 
        å lage apper som er enkle å forstå, men 
        også deilig å bruke.
        """
    
    let education: String = "Bachelor i informasjonsteknologi Frontend- og Mobilutvikling"
    
    
    let school: String = "Høyskolen Kristiania"
    let startYear: Int = 2024
    let gradYear: Int = 2027
    
    var body: some View {
        
        ScrollView{
            
            VStack(spacing: 24) {
                // MARK: - Profilkort
                
                VStack{
                    
                    // Husk rekkefølgen!!! gjenbrukbar kode
                    Image("profile_bilde")
                        .resizable()
                        .scaledToFill()
                        .frame(width: 96, height: 96)
                        .clipShape(Circle())
                    
                    Text(name)
                        .font(.title.bold())
                    
                    Text(jobTitle)
                        .font(.title3)
                        .foregroundStyle(.secondary)
                    
                    HStack{
                        Label(city,
                              systemImage: "location.fill")
                        Label("\(age)",
                              systemImage: "person.fill")
                    }
                }
                //view tar max bredde common practice
                .frame(maxWidth: .infinity)
                .padding()
                .background(.background)
                .cornerRadius(24)
                
                // MARK: - Kontakt meg
                
                VStack(alignment: .leading, spacing: 16){
                    Text("Kontakt meg")
                        .font(.title2.bold())
                    
                    Divider()
                    
                    //Link klikkbare elementer
                    Link(destination: emailLink) {
                        HStack{
                            Label(email, systemImage:"envelope.front")
                            Spacer()
                            Image(systemName:"arrow.up.right")
                        }
                    }
                    
                    Link(destination: phoneLink){
                        HStack {
                            Label(phone, systemImage:"phone")
                            Spacer()
                            Image(systemName: "arrow.up.right")
                        }
                    }
                    
                    Link(destination: linkedInLink){
                        HStack{
                            Label(linkedIn, systemImage: "link")
                            Spacer()
                            Image(systemName: "arrow.up.right")
                        }
                    }
                }            .frame(maxWidth: .infinity)
                    .padding()
                    .background(.background)
                    .cornerRadius(24)
                
                // MARK: - Om meg
                
                VStack(alignment: .leading, spacing: 16){
                    Text("Om meg")
                        .font(.title2.bold())
                    
                    Divider()
                    
                    Text(summary)
                        .foregroundStyle(.secondary)
                        .lineSpacing(4)
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(.background)
                .cornerRadius(24)
                
                // MARK: - Utdanning
                
                VStack(alignment: .leading){
                    Text("Utdanning")
                        .font(.title2.bold())
                    
                    Divider()
                    
                    HStack(spacing: 12){
                        
                        //SF symboler endres størrelse med font
                        Image(systemName: "graduationcap.fill")
                            .font(.title2)
                        
                        VStack(alignment: .leading, spacing: 4){
                            Text(education)
                                .font(.headline)
                            Text(school)
                                .foregroundStyle(.secondary)
                            Text("\(startYear) - \(gradYear)")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        
                    }
                    
                    
                }
                
                // MARK: - Portefølje
                VStack(alignment: .leading){
                    Text("Portefølje")
                        .font(.title2.bold())
                    Divider()
                    VStack(alignment: .leading, spacing: 4){
                        NavigationLink {
                            PortfolioView()
                        } label: { // TODO: Legg til alle prosjekter en etter en
                            Text("Tilgjengelige Prosjekter")
                                .font(.title2.bold())
                        }
                    }
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(.background)
                .cornerRadius(24)
            }
            .padding()
        }
        //typisk bakgrunnsfarge
        //navigationTitle skal brukes på alle views
        .background(Color(uiColor: .secondarySystemBackground))
        .navigationTitle("Profil")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack{
        ProfileView()
    }
}
