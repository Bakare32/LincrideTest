//
// POISearchService.swift
// MyPlaces

//  Created by Bakare Waris on 10/08/2025.
//
import Foundation
import MapKit

final class POISearchService: POISearchServiceProtocol {
    func searchPOIs(query: String, region: MKCoordinateRegion, completion: @escaping (Result<[PointsOfInterest], Error>) -> Void) {
        let request = MKLocalSearch.Request()
        request.naturalLanguageQuery = query
        request.region = region
        
        let search = MKLocalSearch(request: request)
        search.start { (response, error) in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let mapItems = response?.mapItems else {
                completion(.success([]))
                return
            }
            
            let pois = mapItems.map { PointsOfInterest(mapItem: $0) }
            completion(.success(pois))
        }
    }
}
