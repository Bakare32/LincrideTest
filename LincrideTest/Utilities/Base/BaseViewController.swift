//
// BaseViewController.swift
// MyPlaces

//  Created by Bakare Waris on 10/08/2025.
//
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
