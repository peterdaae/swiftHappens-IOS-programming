//
//  PortfolioView.swift
//  SwiftHappens
//
//  Created by Peter Daae on 01/09/2026.
//

import SwiftUI

struct PortfolioView: View {
    var body: some View {
        Form{
            Section("Oppgaver"){
                NavigationLink {
                    ProfileView()
                } label: {
                    Text("Profile")
                }
                NavigationLink {
                    TicketsView()
                } label: {
                    Text("Tickets")
                }
            }
        }
    }
}

#Preview {
    NavigationStack{
        PortfolioView()

    }
}
