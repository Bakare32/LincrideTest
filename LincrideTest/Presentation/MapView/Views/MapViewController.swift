//
// MapViewController.swift
// MyPlaces

//  Created by Emmanuel Omokagbo on 2/27/25
//  Copyright © 2025 Emmanuel Omokagbo. All rights reserved.


import UIKit
import MapKit

final class MapViewController: BaseViewController {
    
    var coordinator: MainAppCoordinator?
    private var userLocationAnnotation: MKPointAnnotation?
    
    private let viewModel: MapViewModel
    private let mapView = MKMapView()
    private let searchBar = UISearchBar()
    
    init(viewModel: MapViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
        title = "Points of Interest Finder"
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func loadView() {
        super.loadView()
        view.backgroundColor = .systemBackground
        setupViews()
    }
    
    override func configureViews() {
        super.configureViews()
        mapView.delegate = self
        searchBar.delegate = self
        bindViews()
        let favoritesButton = UIBarButtonItem(image: UIImage(systemName: "heart.fill"),
                                              style: .plain,
                                              target: self,
                                              action: #selector(showFavorites))
        favoritesButton.tintColor = .systemRed
        navigationItem.rightBarButtonItem = favoritesButton
    }
    
    private func setupViews() {
        view.addSubview(mapView)
        mapView.anchor(top: view.safeAreaLayoutGuide.topAnchor, leading: view.leadingAnchor, bottom: view.bottomAnchor, trailing: view.trailingAnchor)
        mapView.addSubview(searchBar)
        searchBar.anchor(top: mapView.topAnchor, leading: view.leadingAnchor, bottom: nil, trailing: view.trailingAnchor, padding: .init(top: 20, left: 20, bottom: 0, right: 20))
    }
    
    private func bindViews() {
        viewModel.onLocationUpdated = { [weak self] location in
            guard let self = self else {
                return
            }
            DispatchQueue.main.async {
                let region = MKCoordinateRegion(center: location.coordinate,
                                                latitudinalMeters: 1000,
                                                longitudinalMeters: 1000)
                self.mapView.setRegion(region, animated: true)
                
                if let annotation = self.userLocationAnnotation {
                    annotation.coordinate = location.coordinate
                } else {
                    let annotation = MKPointAnnotation()
                    annotation.coordinate = location.coordinate
                    annotation.title = "Current Location"
                    self.mapView.addAnnotation(annotation)
                    self.userLocationAnnotation = annotation
                }
            }
        }
        
        viewModel.onPOIsUpdated = { [weak self] pois in
            DispatchQueue.main.async {
                if pois.count < 1 {
                    self?.showMessage(title: "Oops!", message: "Your search did not return any results. Try searching for something else", completion: nil)
                } else {
                    self?.updateAnnotations(with: pois)
                }
            }
        }
        
        viewModel.onError = { error in
            self.showMessage(title: "Error", message: error, actionTitle: "Done", completion: nil)
        }
    }
    
    private func updateAnnotations(with pois: [PointsOfInterest]) {
        let annotationsToRemove = mapView.annotations.filter { annotation in
            return (annotation.title ?? "") != "Current Location"
        }
        mapView.removeAnnotations(annotationsToRemove)
        
        for poi in pois {
            let annotation = MKPointAnnotation()
            annotation.title = poi.name
            annotation.subtitle = poi.address
            annotation.coordinate = poi.coordinate
            mapView.addAnnotation(annotation)
        }
    }
    
    @objc private func showFavorites() {
        coordinator?.showFavorites()
    }
    
}

extension MapViewController: UISearchBarDelegate {
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        viewModel.updateSearchQuery(searchText)
    }
    
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        searchBar.resignFirstResponder()
        viewModel.updateSearchQuery(searchBar.text ?? "")
    }
}

extension MapViewController: MKMapViewDelegate {
    func mapView(_ mapView: MKMapView, viewFor annotation: MKAnnotation) -> MKAnnotationView? {
        if annotation is MKUserLocation { return nil }
        let identifier = "POIAnnotation"
        var annotationView = mapView.dequeueReusableAnnotationView(withIdentifier: identifier) as? MKMarkerAnnotationView
        if annotationView == nil {
            annotationView = MKMarkerAnnotationView(annotation: annotation, reuseIdentifier: identifier)
            annotationView?.canShowCallout = true
            annotationView?.rightCalloutAccessoryView = UIButton(type: .detailDisclosure)
        } else {
            annotationView?.annotation = annotation
        }
        return annotationView
    }
    
    func mapView(_ mapView: MKMapView, annotationView view: MKAnnotationView, calloutAccessoryControlTapped control: UIControl) {
        guard let annotation = view.annotation else { return }
        if let poi = viewModel.pois.first(where: {
            abs($0.coordinate.latitude - annotation.coordinate.latitude) < 0.0001 &&
            abs($0.coordinate.longitude - annotation.coordinate.longitude) < 0.0001
        }) {
            coordinator?.showDetailsView(poi: poi)
        } else {
            self.showMessage(title: "Ooops", message: "No details to show. Try another location", completion: nil)
        }
    }
    
    func mapView(_ mapView: MKMapView, regionWillChangeAnimated animated: Bool) {
        searchBar.resignFirstResponder()
    }
    
}
