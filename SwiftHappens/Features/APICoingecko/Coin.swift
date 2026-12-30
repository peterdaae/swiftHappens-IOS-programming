//
//  Coin.swift
//  SwiftHappens
//
//  Created by Peter Daae on 08/09/2026.
//

import Foundation


struct Coin: Identifiable, Decodable {
    let id: String
    let symbol: String
    let name: String
    let market_data: MarketData
    
}

struct MarketData: Decodable {
    let current_price: [String: Double]
    
}
