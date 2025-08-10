//
//  ApplicationCoordinator.swift
//  LincrideTest
//
//  Created by Bakare Waris on 10/08/2025.
//

import UIKit


final class ApplicationCoordinator: Coordinator {
    
    override func start() {
        startMainApp()
    }
        
    func startMainApp() {
        let mainAppCoordinator = MainAppCoordinator(parentCoordinator: self)
        mainAppCoordinator.start()
    }
    
}
