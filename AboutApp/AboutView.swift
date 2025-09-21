//
//  AboutView.swift
//  AboutApp
//
//  Created by Grigory Sapogov on 21.09.2025.
//

import UIKit

class AboutView: UIView {

    private let topContainerView: UIView = {
        let view = UIView()
        view.backgroundColor = .red
        view.layer.cornerRadius = 8
        view.layer.masksToBounds = true
        return view
    }()
    
    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.numberOfLines = 0
        label.text = "Использует файлы cookie и аналогичные технологии, строго необходимые для работы веб-сайта. Для оценки использования веб-сайта, персонализации и улучшения возможностей при просмотре, а также для отображения более актуального контента и рекламных объявлений мы и наши партнеры также хотели бы настроить дополнительные файлы cookie. Эта настройка будет выполнена только при условии вашего согласия. Просмотреть и изме"
        return label
    }()
    
    private let aboutLabel: UILabel = {
        let label = UILabel()
        label.numberOfLines = 1
        label.backgroundColor = .yellow
        return label
    }()
    
    private let aboutChevron: UILabel = {
        let label = UILabel()
        label.numberOfLines = 1
        label.backgroundColor = .yellow
        return label
    }()
    
    private let descriptionContainer: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 0
        stackView.backgroundColor = .green
        return stackView
    }()
    
    private var isExpanded = false
    
    private var aboutLabelTopConstraint: NSLayoutConstraint?
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        commonInit()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(isExpanded: Bool) {
        self.isExpanded = isExpanded
        self.updateView()
    }
}

private extension AboutView {
    func commonInit() {
        setupSubviews()
        setupConstraint()
        setupGesture()
    }
    
    func setupSubviews() {
        addSubview(topContainerView)
        addSubview(descriptionLabel)
        addSubview(descriptionContainer)
        addSubview(aboutLabel)
        descriptionContainer.addArrangedSubview(descriptionLabel)
    }
    
    func setupGesture() {
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(tap))
        self.addGestureRecognizer(tapGesture)
    }
    
    func setupConstraint() {
        topContainerView.translatesAutoresizingMaskIntoConstraints = false
        topContainerView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16).isActive = true
        topContainerView.topAnchor.constraint(equalTo: topAnchor, constant: 16).isActive = true
        topContainerView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16).isActive = true
        topContainerView.heightAnchor.constraint(equalToConstant: 44).isActive = true
        
        descriptionContainer.translatesAutoresizingMaskIntoConstraints = false
        descriptionContainer.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16).isActive = true
        descriptionContainer.topAnchor.constraint(equalTo: topContainerView.bottomAnchor, constant: 16).isActive = true
        descriptionContainer.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16).isActive = true
        
        aboutLabel.translatesAutoresizingMaskIntoConstraints = false
        aboutLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16).isActive = true
        aboutLabelTopConstraint = aboutLabel.topAnchor.constraint(equalTo: descriptionContainer.bottomAnchor, constant: 16)
        aboutLabelTopConstraint?.isActive = true
        
        aboutLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16).isActive = true
        aboutLabel.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -16).isActive = true
        
    }
    
    @objc
    func tap() {
        isExpanded.toggle()
        UIView.animate(withDuration: 0.25, delay: 0, options: [.curveEaseInOut]) {
            self.updateView()
        }
    }
    
    func updateView() {
        self.aboutLabel.text = self.isExpanded ? "Hide" : "Expand"
        self.aboutChevron.text = self.isExpanded ? ">" : "<"
        self.descriptionLabel.isHidden = !self.isExpanded
        self.aboutLabelTopConstraint?.constant = self.isExpanded ? 16 : 0
    }
}
