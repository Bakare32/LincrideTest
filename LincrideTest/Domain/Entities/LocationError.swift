//
// LocationError.swift
// MyPlaces

//  Created by Bakare Waris on 10/08/2025.
//
import Foundation

enum LocationError: Error {
    case permissionDenied
    case permissionRestricted
    case locationUnavailable
    case unknown
}
