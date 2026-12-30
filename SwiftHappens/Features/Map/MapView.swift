//
//  MapView.swift
//  SwiftHappens
//
//  Created by Peter Daae on 21/09/2026.
//

import SwiftUI
import MapKit

struct MapView: View {
    
    @State private var viewModel = MapPlaceViewModel()
    @State private var isHybrid: Bool = false
    
    var body: some View {
        Map(position: $viewModel.position) {
            ForEach(viewModel.places) { place in
                Marker(place.name,
                       systemImage: place.symbol,
                       coordinate: place.coordinate)
                .tint(place.color)
            }
            
            UserAnnotation()
        }
        .mapControls {
            MapUserLocationButton()
            MapCompass()
        }
        .mapStyle(isHybrid ? .hybrid : .standard )
        .onAppear {
            viewModel.requestLocationPermission()
        }
        .overlay(alignment: .bottomTrailing) {
            Button {
                isHybrid.toggle()
            } label: {
                Image(systemName: "map")
                    .font(.title)
            }
            .foregroundStyle(.white)
            .padding()
        }
    }
}

#Preview {
    MapView()
}
