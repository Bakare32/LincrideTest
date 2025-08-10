//
//  AppDI.swift
//  LincrideTest
//
//  Created by Bakare Waris on 10/08/2025.
//

import Foundation

final class AppDI {
    
    static func mapViewModel() -> MapViewModel {
        let favoritesRepo = RealmManager()
        let locationService = LocationService()
        return MapViewModel(favoritesRepository: favoritesRepo,
                            locationService: locationService)
    }
    
    static func mapDetailsViewModel(poi: PointsOfInterest) -> MapDetailsViewModel {
        let favoriteRepository = RealmManager()
        return MapDetailsViewModel(poi: poi,
                                   favoritesRepository: favoriteRepository)
    }
    
    static func favoritePlacesViewModel() -> FavoritePlacesViewModel {
        let favoriteRepository = RealmManager()
        return FavoritePlacesViewModel(favoritesRepository: favoriteRepository)
    }
    
    static func mapViewController() -> MapViewController {
        return MapViewController(viewModel: mapViewModel())
    }
    
    static func mapDetailsViewController(poi: PointsOfInterest) -> MapDetailsViewController {
        MapDetailsViewController(viewModel: mapDetailsViewModel(poi: poi))
    }
    
    static func favoritePlacesViewController() -> FavoritePlacesViewController {
        FavoritePlacesViewController(viewModel: favoritePlacesViewModel())
    }
    
}

