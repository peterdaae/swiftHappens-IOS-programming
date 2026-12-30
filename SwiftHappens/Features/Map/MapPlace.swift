//
//  MapPlace.swift
//  SwiftHappens
//
//  Created by Peter Daae on 21/09/2026.
//

import Foundation
import CoreLocation // For getting coordinates from GPS
// Høyre klikk på google maps locations for coordinates (UTM-standard)
// Remember privacy Location in project
import SwiftUI

struct MapPlace: Identifiable {
    let id = UUID()
    let name: String
    let coordinate: CLLocationCoordinate2D
    let symbol: String
    let color: Color
}
