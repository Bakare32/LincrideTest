//
// POISearchServiceProtocol.swift
// MyPlaces

//  Created by Bakare Waris on 10/08/2025.
//
import Foundation
import MapKit

protocol POISearchServiceProtocol {
    func searchPOIs(query: String, region: MKCoordinateRegion, completion: @escaping (Result<[PointsOfInterest], Error>) -> Void)
}
