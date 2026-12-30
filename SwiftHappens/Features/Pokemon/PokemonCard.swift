//
//  PokemonCard.swift
//  SwiftHappens
//
//  Created by Peter Daae on 08/09/2026.
//

import Foundation

//Ved bruk av ID bruk identifiable
struct PokemonCard: Identifiable, Decodable {
    let id: String
    let name: String
    let number: String
    let rarity: String
    let variant: String
    let imageURL: String
}
