//
// FavoritePlacesViewModel.swift
// MyPlaces

//  Created by Emmanuel Omokagbo on 2/27/25
//  Copyright © 2025 Emmanuel Omokagbo. All rights reserved.


import Foundation

final class FavoritePlacesViewModel {
    private let favoritesRepository: FavoritePlacesRepository
    private(set) var favorites: [PointsOfInterest] = []
    
    init(favoritesRepository: FavoritePlacesRepository) {
        self.favoritesRepository = favoritesRepository
    }
    
    var onFavoritesUpdated: (() -> Void)?
    
    func loadFavorites() {
        favorites = favoritesRepository.fetchFavorites()
        onFavoritesUpdated?()
    }
    
    func getFavorite(at index: Int) -> PointsOfInterest {
        return favorites[index]
    }
    
    func numberOfFavorites() -> Int {
        return favorites.count
    }
    
    func removeFavorite(at index: Int) {
        let poi = favorites[index]
        favoritesRepository.removeFavorite(coordinate: poi.coordinate)
        favorites.remove(at: index)
        onFavoritesUpdated?()
    }
    
}
