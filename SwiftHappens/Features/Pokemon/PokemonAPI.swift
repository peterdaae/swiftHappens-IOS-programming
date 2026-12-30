//
//  PokemonAPI.swift
//  SwiftHappens
//
//  Created by Peter Daae on 08/09/2026.
//

import Foundation


struct PokemonAPI {
    
    func fetchCards() async throws -> [PokemonCard] {
        
        //Check if url is valid before network call
        guard let url = URL(string: "https://aboveapps.no/pitchblack/cards.json") else {
            throw URLError(.badURL)
        }
        
        //Does network call for url
        let (data, response) = try await URLSession.shared.data(from: url)
        
        //Check for valid response
        guard let response = response as? HTTPURLResponse, 200..<300 ~= response.statusCode
        else {
            throw URLError(.badServerResponse)
        }
        
        //Checks bytes received from response
        print("Bytes received: ", data.count)
        
        //Decode data to our objects
        
        let cards = try JSONDecoder().decode([PokemonCard].self, from: data)
        
        
        return cards
    }
}
