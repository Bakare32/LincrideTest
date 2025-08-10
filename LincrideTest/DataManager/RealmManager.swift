//
//  RealmManager.swift
//  LincrideTest
//
//  Created by Bakare Waris on 10/08/2025.
//

import Foundation
import RealmSwift
import CoreLocation

final class RealmManager: FavoritePlacesRepository {
    private let realm: Realm
    
    init() {
        do {
            realm = try Realm()
        } catch {
            fatalError("Failed to initialize Realm: \(error)")
        }
    }
    
    func saveFavorite(poi: PointsOfInterest) {
        let favorite = RealmFavoritePlace(poi: poi)
        do {
            try realm.write {
                realm.add(favorite, update: .modified)
            }
        } catch {
            print("Realm Save Error: \(error)")
        }
    }
    
    func fetchFavorites() -> [PointsOfInterest] {
        let favorites = realm.objects(RealmFavoritePlace.self)
        return favorites.map {
            PointsOfInterest(name: $0.name,
                             category: $0.category,
                             address: $0.address,
                             coordinate: CLLocationCoordinate2D(latitude: $0.latitude, longitude: $0.longitude))
        }
    }
    
    func removeFavorite(coordinate: CLLocationCoordinate2D) {
        if let object = realm.objects(RealmFavoritePlace.self)
            .filter("latitude == %@ AND longitude == %@", coordinate.latitude, coordinate.longitude)
            .first {
            try? realm.write {
                realm.delete(object)
            }
        }
    }
    
    func isFavorite(coordinate: CLLocationCoordinate2D) -> Bool {
        return realm.objects(RealmFavoritePlace.self)
            .filter("latitude == %@ AND longitude == %@", coordinate.latitude, coordinate.longitude)
            .first != nil
    }
}
