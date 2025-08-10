//
// FavoritePlacesRepository.swift
// MyPlaces

//  Created by Emmanuel Omokagbo on 2/27/25
//  Copyright © 2025 Emmanuel Omokagbo. All rights reserved.
	

import Foundation
import CoreLocation

protocol FavoritePlacesRepository {
    func saveFavorite(poi: PointsOfInterest)
    func fetchFavorites() -> [PointsOfInterest]
    func removeFavorite(coordinate: CLLocationCoordinate2D)
    func isFavorite(coordinate: CLLocationCoordinate2D) -> Bool
}
