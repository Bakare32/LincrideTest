//
// MapDetailsViewModel.swift
// MyPlaces

//  Created by Emmanuel Omokagbo on 2/27/25
//  Copyright © 2025 Emmanuel Omokagbo. All rights reserved.


import Foundation
import MapKit

final class MapDetailsViewModel {
    let poi: PointsOfInterest
    private let favoritesRepository: FavoritePlacesRepository
    var onFavoriteStatusChanged: ((Bool) -> Void)?
    
    var isFavorite: Bool = false {
        didSet {
            onFavoriteStatusChanged?(isFavorite)
        }
    }
    
    init(poi: PointsOfInterest,
         favoritesRepository: FavoritePlacesRepository) {
        self.poi = poi
        self.favoritesRepository = favoritesRepository
    }
    
    var name: String { poi.name }
    var address: String { poi.address ?? "Address not available" }
    var category: String { poi.category ?? "Unknown" }
    var coordinate: CLLocationCoordinate2D { poi.coordinate }
    
    func checkIfFavorite() {
        isFavorite = favoritesRepository.isFavorite(coordinate: coordinate)
        onFavoriteStatusChanged?(isFavorite)
    }
    
    func toggleFavorite() {
        let poi = PointsOfInterest(name: name, category: category, address: address, coordinate: coordinate)
        
        if isFavorite {
            favoritesRepository.removeFavorite(coordinate: coordinate)
        } else {
            favoritesRepository.saveFavorite(poi: poi)
        }
        
        isFavorite.toggle()
    }
}
