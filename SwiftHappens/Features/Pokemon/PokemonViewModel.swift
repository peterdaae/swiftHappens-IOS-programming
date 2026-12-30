//
//  PokemonViewModel.swift
//  SwiftHappens
//
//  Created by Peter Daae on 08/09/2026.
//

import Foundation
import Observation

@Observable
class PokemonViewModel {
    
    var cards: [PokemonCard] = []
    var isLoading: Bool = false
    var errorMessage: String? //Optional, kan være null
    
    private let api = PokemonAPI()
    
    func loadCards() async {
        
        isLoading = true
        errorMessage = nil //nil = null
        
        print("✅ loadCards initialized...")
        
        do {
            cards = try await api.fetchCards()
            print("Antall kort: ", cards.count)
        }
        
        catch {
            errorMessage = "Fetching cards failed"
        }
        
        isLoading = false
    }
}
