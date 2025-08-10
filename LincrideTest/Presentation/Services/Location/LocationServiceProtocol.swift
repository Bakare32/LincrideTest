//
// LocationServiceProtocol.swift
// MyPlaces

//  Created by Emmanuel Omokagbo on 2/27/25
//  Copyright © 2025 Emmanuel Omokagbo. All rights reserved.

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
