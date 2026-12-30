//
//  MapPlaceViewModel.swift
//  SwiftHappens
//
//  Created by Peter Daae on 21/09/2026.
//

import Foundation
import Observation
import MapKit
import SwiftUI

@Observable
class MapPlaceViewModel {
    
    var position: MapCameraPosition = .region(
            MKCoordinateRegion(
                center: CLLocationCoordinate2D(
                    latitude: 60.39299,
                    longitude: 5.3415
                ),
                span: MKCoordinateSpan(
                    latitudeDelta: 0.08,
                    longitudeDelta: 0.08
                )
            )
        )
    
    let places: [MapPlace] = [
        MapPlace(
            name: "Banzha",
            coordinate: CLLocationCoordinate2D(
                latitude: 60.390968,
                longitude: 5.321267
            ),
            symbol: "heart.fill",
            color: .purple
        ),
        MapPlace(
            name: "Fløyen",
            coordinate: CLLocationCoordinate2D(
                latitude: 60.39389,
                longitude: 5.34541
            ),
            symbol: "mountain",
            color: .red
        ),
        MapPlace(
            name: "Ulriken",
            coordinate: CLLocationCoordinate2D(
                latitude: 60.37674,
                longitude: 5.39343
            ),
            symbol: "mountain",
            color: .blue
        ),
    ]
    
    private let locationManager = CLLocationManager()
    
    func requestLocationPermission() {
        locationManager.requestWhenInUseAuthorization()
    }
}
