//
// BaseViewController.swift
// MyPlaces

//  Created by Emmanuel Omokagbo on 2/27/25
//  Copyright © 2025 Emmanuel Omokagbo. All rights reserved.
	

import UIKit

class BaseViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        configureViews()
        observeChildViewControllers()
    }
    
    func configureViews() {}
    
    func observeChildViewControllers() {}

}
