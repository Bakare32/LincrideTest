//
// LocationServiceProtocol.swift
// MyPlaces

//  Created by Bakare Waris on 10/08/2025.
//
import Foundation
import CoreLocation

protocol LocationServiceProtocol: AnyObject {
    var currentLocation: CLLocation? { get }
    var onLocationUpdate: ((CLLocation) -> Void)? { get set }
    var onAuthorizationChange: ((CLAuthorizationStatus) -> Void)? { get set }
    var onLocationManagerError: ((String) -> Void)? { get set }
    var onLocationError: ((LocationError) -> Void)? { get set }
    func requestLocation()
    func startUpdatingLocation()
    func stopUpdatingLocation()
}
