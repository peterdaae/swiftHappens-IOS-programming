//
//  API.swift
//  SwiftHappens
//
//  Created by Peter Daae on 07/09/2026.
//

import Foundation

struct API {
    
    //Funksjon input parameter med from: vg.no -> asynkront med unntakshåndtering -> returnerer String
    func fetchData(from urlString: String) async throws -> String {
        
        //Denne betingelsen må være sann for at vi skulle forsette, aka break and return if fails
        guard let url = URL(string: urlString) else {
            //Hvis URL ikke gyldig avslutt med error message
            throw URLError(.badURL)
        }
        
        print("✅ Sending request to: ", url)
        
        //Network call with return of tuple with Data and URL Response
        let (data, _) = try await URLSession.shared.data(from: url)
        
        print("✅ Antall bytes:", data.count)
        
        return String(decoding: data, as: UTF8.self)
    }
    
}
