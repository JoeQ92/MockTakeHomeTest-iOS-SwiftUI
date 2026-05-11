//
//  DetailsViewController.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 18/02/2026.
//

import UIKit

final class DetailsViewController: UIViewController {
    private let viewModel: DetailsViewModel
    private lazy var stackView = makeStackView()
    private lazy var imageView = makeImageView()
    private lazy var imageLoadingIndicator = makeImageLoadingIndicator()

    init(viewModel: DetailsViewModel) {
        self.viewModel = viewModel

        super.init(nibName: nil, bundle: nil)

        buildUI()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        fetchImage()
    }
}

// MARK: - Build UI
private extension DetailsViewController {
    
    func buildUI() {
        self.title = viewModel.title
        view.backgroundColor = .systemBackground

        view.prepareSubviewsForAutolayout(stackView)
        stackView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20).isActive = true
        stackView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 32).isActive = true
        stackView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -32).isActive = true
        stackView.bottomAnchor.constraint(lessThanOrEqualTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20).isActive = true

        if viewModel.imageUrl != nil {
            stackView.addArrangedSubview(imageView)
            imageView.prepareSubviewsForAutolayout(imageLoadingIndicator)
            imageLoadingIndicator.centerXAnchor.constraint(equalTo: imageView.centerXAnchor).isActive = true
            imageLoadingIndicator.centerYAnchor.constraint(equalTo: imageView.centerYAnchor).isActive = true
        }

        for detailRow in viewModel.rows {
            stackView.addArrangedSubview(makeDetailRowView(detailRow))
        }
    }

    func makeStackView() -> UIStackView {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 20
        return stackView
    }

    func makeImageView() -> UIImageView {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.heightAnchor.constraint(equalToConstant: 200).isActive = true
        return imageView
    }

    func makeImageLoadingIndicator() -> UIActivityIndicatorView {
        let indicator = UIActivityIndicatorView(style: .medium)
        indicator.hidesWhenStopped = true
        return indicator
    }

    func makeDetailRowView(_ detailRow: DetailRow) -> DetailRowView {
        let row = DetailRowView(detailRow: detailRow)
        row.heightAnchor.constraint(equalToConstant: 30).isActive = true
        return row
    }
}

// MARK: - Update UI
private extension DetailsViewController {
    func fetchImage() {
        guard let imageUrl = viewModel.imageUrl else { return }

        imageLoadingIndicator.startAnimating()
        Task {
            await imageView.fetchImage(with: imageUrl, placeholder: UIImage(systemName: "person.crop.circle"))
            imageLoadingIndicator.stopAnimating()
        }
    }
}
