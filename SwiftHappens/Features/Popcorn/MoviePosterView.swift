//
//  MoviePosterView.swift
//  SwiftHappens
//
//  Created by Peter Daae on 01/09/2026.
//

import SwiftUI

struct MoviePosterView: View {
    
    //settes som string ikke url fordi xcode ikke vet om string eller url
    let posterURL: String
    
    var body: some View {
        

        
        //Asynkron bilde
        AsyncImage(url: URL(string: posterURL)) { img in
            img
                .resizable() //Dette bildet størrelse kan endres
                .scaledToFill() //Skaleres til å fylle rammen den får
        } placeholder: {
            //Stacker ting oppå hverandre
            ZStack{
                Color.gray.opacity(0.15)
                
                ProgressView() //loading progress symbol
            }
        }
        .clipped()
        .cornerRadius(12)
    }
}

#Preview {
    let posterURL = "https://media.themoviedb.org/t/p/w440_and_h660_face/3Tf8vXykYhzHdT0BtsYTp570JGQ.jpg"
    MoviePosterView(posterURL: posterURL)
        .frame(width: 80 , height: 220)
}
