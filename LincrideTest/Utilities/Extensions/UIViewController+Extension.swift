//
// UIViewController+Extension.swift
// MyPlaces

//  Created by Bakare Waris on 10/08/2025.
//

import UIKit

extension UIViewController {
    
    typealias AlertAction = () -> Void
    typealias AlertButtonAction = (String, AlertAction)
    
    func showMessage(title: String, message: String, actionTitle: String = "Ok", completion: ((UIAlertAction) -> Void)? ) {
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
            alert.popoverPresentationController?.sourceView = self.view
            alert.popoverPresentationController?.sourceRect = self.view.frame
            alert.addAction(UIAlertAction(title: actionTitle, style: .default, handler: completion))
            self.present(alert, animated: true, completion: nil)
        }
    }
}
