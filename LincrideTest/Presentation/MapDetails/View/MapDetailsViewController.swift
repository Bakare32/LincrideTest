//
// MapDetailsViewController.swift
// MyPlaces

//  Created by Emmanuel Omokagbo on 2/27/25
//  Copyright © 2025 Emmanuel Omokagbo. All rights reserved.


import UIKit
import MapKit

final class MapDetailsViewController: BaseViewController {
    
    var coordinator: MainAppCoordinator?
    
    private var favoritesButton: UIBarButtonItem!
    private let viewModel: MapDetailsViewModel
    private let nameLabel = UILabel()
    private let addressLabel = UILabel()
    private let categoryLabel = UILabel()
    private let mapView = MKMapView()
    
    init(viewModel: MapDetailsViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func configureViews() {
        super.configureViews()
        title = viewModel.name
        setupViews()
        populateData()
        bindViews()
        viewModel.checkIfFavorite()
    }
    
    private func setupViews() {
        favoritesButton = UIBarButtonItem(image: UIImage(systemName: "heart"),
                                          style: .plain,
                                          target: self,
                                          action: #selector(saveFavoriteTapped))
        favoritesButton.tintColor = .systemRed
        navigationItem.rightBarButtonItem = favoritesButton
        nameLabel.font = UIFont.boldSystemFont(ofSize: 24)
        addressLabel.font = UIFont.systemFont(ofSize: 16)
        addressLabel.numberOfLines = 0
        categoryLabel.font = UIFont.systemFont(ofSize: 16)
        categoryLabel.textColor = .gray
        mapView.isUserInteractionEnabled = false
        
        view.addSubviews(nameLabel, addressLabel, categoryLabel, mapView)
        let safeArea = view.safeAreaLayoutGuide
        
        nameLabel.anchor(top: safeArea.topAnchor, leading: safeArea.leadingAnchor,
                         bottom: nil, trailing: safeArea.trailingAnchor,
                         padding: .init(top: 16, left: 16, bottom: 0, right: 16))
        
        categoryLabel.anchor(top: nameLabel.bottomAnchor, leading: nameLabel.leadingAnchor,
                             bottom: nil, trailing: nameLabel.trailingAnchor,
                             padding: .init(top: 8, left: 0, bottom: 0, right: 0))
        
        addressLabel.anchor(top: categoryLabel.bottomAnchor, leading: nameLabel.leadingAnchor,
                            bottom: nil, trailing: nameLabel.trailingAnchor,
                            padding: .init(top: 8, left: 0, bottom: 0, right: 0))
        
        mapView.anchor(top: addressLabel.bottomAnchor, leading: nameLabel.leadingAnchor,
                       bottom: nil, trailing: nameLabel.trailingAnchor,
                       padding: .init(top: 16, left: 0, bottom: 0, right: 0))
        mapView.constrainHeight(constant: 200)
    }
    
    private func populateData() {
        nameLabel.text = viewModel.name
        addressLabel.text = viewModel.address
        categoryLabel.text = "Category: \(viewModel.category)"
        
        let coordinate = viewModel.coordinate
        let region = MKCoordinateRegion(center: coordinate,
                                        latitudinalMeters: 500,
                                        longitudinalMeters: 500)
        mapView.setRegion(region, animated: false)
        
        let annotation = MKPointAnnotation()
        annotation.coordinate = coordinate
        annotation.title = viewModel.name
        mapView.addAnnotation(annotation)
    }
    
    private func bindViews() {
        viewModel.onFavoriteStatusChanged = { [weak self] isFavorite in
            guard let self = self else { return }
            let imageName = isFavorite ? "heart.fill" : "heart"
            self.favoritesButton.image = UIImage(systemName: imageName)
        }
    }
    
    @objc private func saveFavoriteTapped() {
        viewModel.toggleFavorite()
    }
    
}
