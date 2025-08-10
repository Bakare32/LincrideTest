//
// POISearchServiceProtocol.swift
// MyPlaces

//  Created by Emmanuel Omokagbo on 2/27/25
//  Copyright © 2025 Emmanuel Omokagbo. All rights reserved.
	
import Foundation
import MapKit

protocol POISearchServiceProtocol {
    func searchPOIs(query: String, region: MKCoordinateRegion, completion: @escaping (Result<[PointsOfInterest], Error>) -> Void)
}
