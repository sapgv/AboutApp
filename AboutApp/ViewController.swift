//
//  ViewController.swift
//  AboutApp
//
//  Created by Grigory Sapogov on 21.09.2025.
//

import UIKit

class ViewController: UIViewController {

    private let aboutView = AboutView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        aboutView.backgroundColor = .lightGray
        setupSubviews()
        setupConstraint()
        aboutView.configure(isExpanded: false)
    }


}

extension ViewController {
    func setupSubviews() {
        view.addSubview(aboutView)
    }
    
    func setupConstraint() {
        aboutView.translatesAutoresizingMaskIntoConstraints = false
        aboutView.leadingAnchor.constraint(equalTo: view.leadingAnchor).isActive = true
        aboutView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor).isActive = true
        aboutView.trailingAnchor.constraint(equalTo: view.trailingAnchor).isActive = true
    }
}
