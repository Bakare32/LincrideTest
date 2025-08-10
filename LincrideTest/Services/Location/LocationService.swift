//
// LocationService.swift
// MyPlaces

//  Created by Emmanuel Omokagbo on 2/27/25
//  Copyright © 2025 Emmanuel Omokagbo. All rights reserved.

import Foundation
import CoreLocation

final class LocationService: NSObject, LocationServiceProtocol {
    static let shared = LocationService()
    
    private let locationManager: CLLocationManager
    private var lastKnownLocation: CLLocation?
    var currentLocation: CLLocation? { locationManager.location }
    
    var onLocationUpdate: ((CLLocation) -> Void)?
    var onAuthorizationChange: ((CLAuthorizationStatus) -> Void)?
    var onLocationManagerError: ((String) -> Void)?
    var onLocationError: ((LocationError) -> Void)?
    
    override init() {
        self.locationManager = CLLocationManager()
        super.init()
        self.locationManager.delegate = self
        self.locationManager.desiredAccuracy = kCLLocationAccuracyBest
    }
    
    func requestLocation() {
        locationManager.requestWhenInUseAuthorization()
    }
    
    func startUpdatingLocation() {
        let status = CLLocationManager().authorizationStatus
        if status == .authorizedWhenInUse || status == .authorizedAlways {
            if let cachedLocation = locationManager.location {
                onLocationUpdate?(cachedLocation)
            }
            locationManager.requestLocation()
        } else {
            onLocationError?(.permissionDenied)
        }
    }
    
    func stopUpdatingLocation() {
        locationManager.stopUpdatingLocation()
    }
}

extension LocationService: CLLocationManagerDelegate {
    func locationManager(_ manager: CLLocationManager, didChangeAuthorization status: CLAuthorizationStatus) {
        onAuthorizationChange?(status)
        switch manager.authorizationStatus {
        case .authorizedWhenInUse, .authorizedAlways:
            startUpdatingLocation()
        case .denied:
            onLocationError?(.permissionDenied)
        case .restricted:
            onLocationError?(.permissionRestricted)
        case .notDetermined:
            locationManager.requestWhenInUseAuthorization()
        default:
            break
        }
    }
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let newLocation = locations.last else { return }
        if let lastLocation = lastKnownLocation {
            let distance = newLocation.distance(from: lastLocation)
            if distance < 10 {
                return
            }
        }
        
        lastKnownLocation = newLocation
        onLocationUpdate?(newLocation)
    }
    
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        self.onLocationManagerError?(error.localizedDescription)
    }
}
