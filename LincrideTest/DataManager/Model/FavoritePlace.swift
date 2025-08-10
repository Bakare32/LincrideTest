//
//  FavoritePlace.swift
//  LincrideTest
//
//  Created by Bakare Waris on 10/08/2025.
//

import Foundation
import CoreLocation

struct FavoritePlace {
    let name: String
    let category: String?
    let address: String?
    let latitude: Double
    let longitude: Double
    
    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
    
    init(poi: PointsOfInterest) {
        self.name = poi.name
        self.category = poi.category
        self.address = poi.address
        self.latitude = poi.coordinate.latitude
        self.longitude = poi.coordinate.longitude
    }
    
    func toPOI() -> PointsOfInterest {
        PointsOfInterest(name: name, category: category, address: address, coordinate: coordinate)
    }
}

