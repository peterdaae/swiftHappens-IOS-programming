//
//  MovieDetailsView.swift
//  SwiftHappens
//
//  Created by Peter Daae on 01/09/2026.
//

import SwiftUI

struct MovieDetailsView: View {
    let movie: Movie
    
    var body: some View {
        //Form scrollable, sammed List -> Form skal bygges med ulike handlinger som en settings screen i en app
        
        // MARK: - Poster View
        
        Form {
            Section(""){
                HStack(){
                    
                    Spacer()
                    
                    MoviePosterView(posterURL: movie.posterURL)
                        .frame(width: 100, height: 270)
                    
                    Spacer()
                }
            }
            .listRowBackground(Color.clear)
            
            Section("About"){
                HStack {
                    Text("Title")
                    Spacer()
                    Text(movie.title)
                        .foregroundStyle(.secondary)
                }
                HStack {
                    Text("Year")
                    Spacer()
                    Text(String(movie.year))
                        .foregroundStyle(.secondary)
                }
                HStack{
                    Text("Rating")
                    Spacer()
                    Label {
                        Text("\(movie.rating, specifier: "%.1f")")
                            .foregroundStyle(.secondary)
                    } icon: {
                        Image(systemName: "flame")
                            .foregroundStyle(.red)
                    }
                }
            }
            Section("Overview"){
                Text(movie.summary)
                    .lineSpacing(6) //mellom setninger
            }
            // Struct har identifiable, løsning med id: \.self istedefor standard for each
            Section("Actors"){
                ForEach(movie.actors, id: \.self){
                    actor in
                    Text(actor)
                }
            }
        }
        .navigationTitle(movie.title)
        .navigationBarTitleDisplayMode(.large)
    }
}

#Preview {
    let movie = movies.first! //optionals vi vet at det er en verdi her, forced
    MovieDetailsView(movie: movie)
}
