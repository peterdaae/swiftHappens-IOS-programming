//
//  CoingeckoViewModel.swift
//  SwiftHappens
//
//  Created by Peter Daae on 08/09/2026.
//

import Foundation
import Observation

@Observable
class CoingeckoViewModel{
    
    var coin: Coin?
    var errorMessage: String?
    var isLoading: Bool = false
    
    private let api = CoingeckoAPI()
    
    func fetchCoin() async {
        isLoading = true
        errorMessage = nil
        
        do {
            coin = try await api.fetchCoin()
        }
        catch {
            errorMessage = "Fetching coin failed: \(error.localizedDescription)"
        }
        
        isLoading = false
    }
    
}
