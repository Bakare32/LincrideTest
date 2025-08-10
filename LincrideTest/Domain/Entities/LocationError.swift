//
// LocationError.swift
// MyPlaces

//  Created by Emmanuel Omokagbo on 2/27/25
//  Copyright © 2025 Emmanuel Omokagbo. All rights reserved.
	
import Foundation

enum LocationError: Error {
    case permissionDenied
    case permissionRestricted
    case locationUnavailable
    case unknown
}
