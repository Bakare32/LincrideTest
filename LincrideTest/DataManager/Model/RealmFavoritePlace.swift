//
//  RealmFavoritePlace.swift
//  LincrideTest
//
//  Created by Bakare Waris on 10/08/2025.
//

import Foundation
import RealmSwift
import CoreLocation

class RealmFavoritePlace: Object {
    @objc dynamic var id = UUID().uuidString
    @objc dynamic var name: String = ""
    @objc dynamic var category: String? = nil
    @objc dynamic var address: String? = nil
    @objc dynamic var latitude: Double = 0.0
    @objc dynamic var longitude: Double = 0.0
    
    override static func primaryKey() -> String? {
        return "id"
    }
    
    convenience init(poi: PointsOfInterest) {
        self.init()
        self.name = poi.name
        self.category = poi.category
        self.address = poi.address
        self.latitude = poi.coordinate.latitude
        self.longitude = poi.coordinate.longitude
    }
    
    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
    
    func toDomain() -> PointsOfInterest {
        return PointsOfInterest(name: name,
                                category: category,
                                address: address,
                                coordinate: CLLocationCoordinate2D(latitude: latitude, longitude: longitude))
    }
}

