//
//  ContentView.swift
//  SwiftHappens
//
//  Created by Peter Daae on 24/08/2026.
//

import SwiftUI

struct ContentView: View {

    var body: some View {
        TabView {
            Tab("Profile", systemImage: "person") {NavigationStack{ProfileView()}
            }
            
            Tab("Popcorn", systemImage: "popcorn")
            {NavigationStack {Movies()}
            }
            
            Tab("API", systemImage: "book.and.wrench")
            {NavigationStack {APITesterView()}
            }
            
            Tab("Pokemon", systemImage: "menucard")
            {NavigationStack {PokemonView()}}
            
            Tab("Coin", systemImage: "bitcoinsign.circle")
            {NavigationStack {CoingeckoView()}}
            
            Tab("Instagram", systemImage: "camera")
            {NavigationStack {InstagramProfileView()}}
            
            Tab("Map", systemImage: "mountain2.fill")
            {NavigationStack {MapView()}}
            
        }
        
    }
}

#Preview {
    ContentView()
}
