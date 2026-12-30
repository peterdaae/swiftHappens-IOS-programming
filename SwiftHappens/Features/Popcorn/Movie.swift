//
//  Movie.swift
//  SwiftHappens
//
//  Created by Peter Daae on 01/09/2026.
//

import SwiftUI

struct Movie: Identifiable {
    let id = UUID() //Hash verdi, unik -> API brukes deres egen id-verdier
    
    let title: String
    let year: Int
    let posterURL: String
    let summary: String
    let rating: Double
    let actors: [String] //Array av string
}

//Array av movie objekter, id allerede initialisert
let movies: [Movie] = [
    Movie(title: "The Godfather",
          year: 1972,
          posterURL: "https://media.themoviedb.org/t/p/w440_and_h660_face/3Tf8vXykYhzHdT0BtsYTp570JGQ.jpg",
          summary: "Spanning the years 1945 to 1955, a chronicle of the fictional Italian-American Corleone crime family. When organized crime family patriarch, Vito Corleone barely survives an attempt on his life, his youngest son, Michael steps in to take care of the would-be killers, launching a campaign of bloody revenge.",
          rating: 8.7,
          actors: ["Marlon Brando", "Al Pacino", "James Caan", "Robert Duvall", "Diane Keaton"]),
    
    Movie(title: "The Godfather",
          year: 1972,
          posterURL: "https://media.themoviedb.org/t/p/w440_and_h660_face/oaIPuKuJM8IdpgWSmNe9bBiyvRY.jpg",
          summary: "Spanning the years 1945 to 1955, a chronicle of the fictional Italian-American Corleone crime family. When organized crime family patriarch, Vito Corleone barely survives an attempt on his life, his youngest son, Michael steps in to take care of the would-be killers, launching a campaign of bloody revenge.",
          rating: 8.7,
          actors: ["Marlon Brando", "Al Pacino", "James Caan", "Robert Duvall", "Diane Keaton"]),
    
    Movie(title: "The Godfather",
          year: 1972,
          posterURL: "https://media.themoviedb.org/t/p/w440_and_h660_face/xwrCI0EWKNjJNYXpyHkIlILSM0s.jpg",
          summary: "Spanning the years 1945 to 1955, a chronicle of the fictional Italian-American Corleone crime family. When organized crime family patriarch, Vito Corleone barely survives an attempt on his life, his youngest son, Michael steps in to take care of the would-be killers, launching a campaign of bloody revenge.",
          rating: 8.7,
          actors: ["Marlon Brando", "Al Pacino", "James Caan", "Robert Duvall", "Diane Keaton"]),
    
    Movie(title: "The Godfather",
          year: 1972,
          posterURL: "https://media.themoviedb.org/t/p/w440_and_h660_face/iVZ3JAcAjmguGPnRNfWFOtLHOuY.jpg",
          summary: "4Spanning the years 1945 to 1955, a chronicle of the fictional Italian-American Corleone crime family. When organized crime family patriarch, Vito Corleone barely survives an attempt on his life, his youngest son, Michael steps in to take care of the would-be killers, launching a campaign of bloody revenge.",
          rating: 8.7,
          actors: ["Marlon Brando", "Al Pacino", "James Caan", "Robert Duvall", "Diane Keaton"]),
    
    Movie(title: "The Godfather",
          year: 1972,
          posterURL: "https://media.themoviedb.org/t/p/w440_and_h660_face/cvaFvwY33wTCrcrJr2ZlMq2ocfX.jpg",
          summary: "5Spanning the years 1945 to 1955, a chronicle of the fictional Italian-American Corleone crime family. When organized crime family patriarch, Vito Corleone barely survives an attempt on his life, his youngest son, Michael steps in to take care of the would-be killers, launching a campaign of bloody revenge.",
          rating: 8.7,
          actors: ["Marlon Brando", "Al Pacino", "James Caan", "Robert Duvall", "Diane Keaton"]),
]
