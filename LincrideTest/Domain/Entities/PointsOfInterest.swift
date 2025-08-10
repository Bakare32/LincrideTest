//
// PointsOfInterest.swift
// MyPlaces

//  Created by Emmanuel Omokagbo on 2/27/25
//  Copyright © 2025 Emmanuel Omokagbo. All rights reserved.
	

import Foundation
import CoreLocation
import MapKit

struct PointsOfInterest {
    let name: String
    let category: String?
    let address: String?
    let coordinate: CLLocationCoordinate2D
    
    init(mapItem: MKMapItem) {
        self.name = mapItem.name ?? "Unknown"
        self.category = mapItem.pointOfInterestCategory?.rawValue
        self.address = mapItem.placemark.title
        self.coordinate = mapItem.placemark.coordinate
    }
    
    init(name: String, category: String?, address: String?, coordinate: CLLocationCoordinate2D) {
        self.name = name
        self.category = category
        self.address = address
        self.coordinate = coordinate
    }
}
