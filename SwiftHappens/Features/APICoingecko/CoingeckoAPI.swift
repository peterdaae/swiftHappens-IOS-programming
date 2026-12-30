//
//  CoingeckoAPI.swift
//  SwiftHappens
//
//  Created by Peter Daae on 08/09/2026.
//

import Foundation

struct CoingeckoAPI {
    
    func fetchCoin() async throws -> Coin {
        
        guard let url = URL(string: "https://api.coingecko.com/api/v3/coins/bitcoin") else {
            
            throw URLError(.badURL)
        }
        
        print("✅ Sending request to: ", url)
        
        let (data, _) = try await URLSession.shared.data(from: url)
        
        print("✅ Antall bytes:", data.count)
        
        return try JSONDecoder().decode(Coin.self, from: data)
        
    }
}
