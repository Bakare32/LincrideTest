//
// FavoritePlacesRepository.swift
// MyPlaces

//  Created by Bakare Waris on 10/08/2025.
//

import Foundation
import CoreLocation

protocol FavoritePlacesRepository {
    func saveFavorite(poi: PointsOfInterest)
    func fetchFavorites() -> [PointsOfInterest]
    func removeFavorite(coordinate: CLLocationCoordinate2D)
    func isFavorite(coordinate: CLLocationCoordinate2D) -> Bool
}
