//
//  MainAppCoordinator.swift
//  LincrideTest
//
//  Created by Bakare Waris on 10/08/2025.
//

import UIKit

final class MainAppCoordinator: Coordinator{
    override func start() {
        showMainMapView()
    }
        
    func showMainMapView() {
        let viewController = AppDI.mapViewController()
        viewController.coordinator = self
        push(viewController: viewController)
    }
    
    func showDetailsView(poi: PointsOfInterest) {
        let viewController = AppDI.mapDetailsViewController(poi: poi)
        viewController.coordinator = self
        push(viewController: viewController)
    }
    
    func showFavorites() {
        let viewController = AppDI.favoritePlacesViewController()
        viewController.coordinator = self
        push(viewController: viewController)
    }
    
}

