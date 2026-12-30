//
//  PokemonView.swift
//  SwiftHappens
//
//  Created by Peter Daae on 08/09/2026.
//

import SwiftUI

struct PokemonView: View {
    
    @State private var viewModel = PokemonViewModel()
    @State private var searchText = ""
        
    //defined columns for grid, easy adjustable
    private let columns = [
        GridItem(.flexible(), spacing: 10),
        GridItem(.flexible(), spacing: 10),
        GridItem(.flexible(), spacing: 10)
    ]
    
    private var filteredCards: [PokemonCard]{
        guard !searchText.isEmpty else {
            return viewModel.cards
        }
        
        return viewModel.cards.filter { card in
            card.name.localizedCaseInsensitiveContains(searchText)
        }
    }
    
    var body: some View {
        Group {
            
            ///If viewModel is loading data
            if viewModel.isLoading {
                ProgressView()
            }
            ///Else if errormessage exists
            else if let errorMessage = viewModel.errorMessage {
                ContentUnavailableView("Noe gikk galt", systemImage: "exclamationmark.triangle.fill", description: Text(errorMessage))
            }
            ///Else if everything is successful
            else {
                cardGrid
            }
            
        }
        .navigationTitle("Pitch Black")
        .searchable(text: $searchText,
                    placement: .navigationBarDrawer,
                    prompt: "Søk på navn")
        .task {
            await viewModel.loadCards()
        }
    }
    
    private var cardGrid: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 16) {
                ForEach(filteredCards) { card in
                    PokemonCardView(card: card, isCollected: false)
                }
            }
            .padding(.horizontal, 12)
            .padding(.vertical)
        }
    }
}


#Preview {
    NavigationStack{
        PokemonView()
    }
}
