//
// MapViewModel.swift
// MyPlaces

//  Created by Emmanuel Omokagbo on 2/27/25
//  Copyright © 2025 Emmanuel Omokagbo. All rights reserved.
	

import Foundation
import MapKit
import CoreLocation

final class MapViewModel {

    var onLocationUpdated: ((CLLocation) -> Void)?
    var onPOIsUpdated: (([PointsOfInterest]) -> Void)?
    var onError: ((String) -> Void)?
    
    private(set) var pois: [PointsOfInterest] = []
    private var searchQuery: String = ""
    
    private(set) var currentLocation: CLLocation? {
        didSet {
            if let location = currentLocation {
                region = MKCoordinateRegion(center: location.coordinate,
                                              latitudinalMeters: 1000,
                                              longitudinalMeters: 1000)
            }
        }
    }
    private(set) var region: MKCoordinateRegion?
    
    private let favoritesRepository: FavoritePlacesRepository
    private let locationService: LocationServiceProtocol
    
    init(favoritesRepository: FavoritePlacesRepository,
         locationService: LocationServiceProtocol) {
        self.favoritesRepository = favoritesRepository
        self.locationService = locationService
        setupLocationService()
    }
    
    private func setupLocationService() {
        locationService.onLocationUpdate = { [weak self] location in
            DispatchQueue.main.async {
                self?.currentLocation = location
                self?.onLocationUpdated?(location)
            }
        }
        locationService.onAuthorizationChange = { [weak self] status in
            switch status {
            case .authorizedAlways, .authorizedWhenInUse:
                break
            default:
                self?.onError?("Location has been denied. Please, grant MyPlaces location permission in order to get points of interest around you")
            }
        }
        locationService.onLocationManagerError = { [weak self] errorMessage in
            self?.onError?(errorMessage)
        }
        locationService.onLocationError = { [weak self] error in
            let message: String
            switch error {
            case .permissionDenied:
                message = "Location permission denied. Please enable it in Settings."
            case .permissionRestricted:
                message = "Location access is restricted."
            case .locationUnavailable:
                message = "Location is unavailable."
            case .unknown:
                message = "An unknown error occurred with location services."
            }
            self?.onError?(message)
        }
        locationService.requestLocation()
        locationService.startUpdatingLocation()
    }
    
    func updateSearchQuery(_ query: String) {
        searchQuery = query
        if searchQuery.count > 0 {
            self.searchPOIs(with: searchQuery)
        }
    }
    
    private func searchPOIs(with query: String) {
        guard currentLocation != nil else {
            onError?("Current location is not available.")
            return
        }
        guard let region = region else {
            onError?("Current region is not available.")
            return
        }
        let searchService = POISearchService()
        searchService.searchPOIs(query: query, region: region) { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let pois):
                    self?.pois = pois
                    self?.onPOIsUpdated?(pois)
                case .failure(let error):
                    self?.onError?(error.localizedDescription)
                }
            }
        }
    }
    
    func saveFavorite(poi: PointsOfInterest) {
        favoritesRepository.saveFavorite(poi: poi)
    }
}
