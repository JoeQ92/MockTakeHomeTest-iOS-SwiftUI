//
//  HomeViewController.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 11/02/2026.
//

import UIKit

final class HomeViewController: UIViewController {

    typealias DiffableDataSource = UICollectionViewDiffableDataSource<HomeSection, HomeItem>

    private let viewModel: HomeViewModelType
    private lazy var stackView = makeStackView()
    private lazy var activityIndicator = makeActivityIndicator()
    private lazy var filter = makeFilter()
    private lazy var paginationStackView = makePaginationStackView()
    private lazy var previousPageButton = makePrevPageButton()
    private lazy var nextPageButton = makeNextPageButton()
    private lazy var collectionView = makeCollectionView()
    private lazy var dataSource = makeDataSource()

    init(viewModel: HomeViewModelType) {
        self.viewModel = viewModel

        super.init(nibName: nil, bundle: nil)

        buildUI()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()

        Task {
            await viewModel.fetchAllInitialPages()
        }
    }

    /// updateProperties() method automatically tracks Observable properties (see viewModel) and updates views when they change.
    override func updateProperties() {
        super.updateProperties()

        updateSnapshot()
        updatePaginationButtons()
        updateLoadingState()
        updateErrorAlert()
    }
}

// MARK: - Build UI
private extension HomeViewController {

    func buildUI() {
        self.title = "Rick and Morty Explorer"
        view.backgroundColor = .systemBackground

        view.prepareSubviewsForAutolayout(stackView, activityIndicator)
        stackView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20).isActive = true
        stackView.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 32).isActive = true
        stackView.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -32).isActive = true
        stackView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20).isActive = true

        activityIndicator.centerXAnchor.constraint(equalTo: view.centerXAnchor).isActive = true
        activityIndicator.centerYAnchor.constraint(equalTo: view.centerYAnchor).isActive = true
    }

    func makeActivityIndicator() -> UIActivityIndicatorView {
        let indicator = UIActivityIndicatorView(style: .large)
        indicator.hidesWhenStopped = true
        return indicator
    }

    func makeStackView() -> UIStackView {
        let stackView = UIStackView(arrangedSubviews: [filter, collectionView, paginationStackView])
        stackView.axis = .vertical
        stackView.spacing = 32
        return stackView
    }

    func makeFilter() -> UISegmentedControl {
        let filter = UISegmentedControl(items: HomeSection.allCases.map{ $0.title })
        filter.accessibilityIdentifier = AccessibilityIdentifiers.Home.filter()
        filter.selectedSegmentIndex = viewModel.selectedFilter.rawValue
        filter.addAction(filterAction(for: filter), for: .valueChanged)
        return filter
    }

    func filterAction(for control: UISegmentedControl) -> UIAction {
        UIAction { [weak self] _ in
            self?.viewModel.selectFilter(HomeSection.allCases[control.selectedSegmentIndex])
        }
    }

    func makePaginationStackView() -> UIStackView {
        let stackView = UIStackView(arrangedSubviews: [previousPageButton, nextPageButton])
        stackView.axis = .horizontal
        stackView.spacing = 16
        stackView.distribution = .fillEqually
        return stackView
    }

    func makePrevPageButton() -> UIButton {
        let button = UIButton(type: .system)
        button.accessibilityIdentifier = AccessibilityIdentifiers.Home.previousButton()
        button.setTitle("Previous Page", for: .normal)
        button.addAction(UIAction { [weak self] _ in
            Task {
                await self?.viewModel.fetchPreviousPage()
            }
        }, for: .touchUpInside)
        return button
    }

    func makeNextPageButton() -> UIButton {
        let button = UIButton(type: .system)
        button.accessibilityIdentifier = AccessibilityIdentifiers.Home.nextButton()
        button.setTitle("Next Page", for: .normal)
        button.addAction(UIAction { [weak self] _ in
            Task {
                await self?.viewModel.fetchNextPage()
            }
        }, for: .touchUpInside)
        return button
    }

    func makeCollectionView() -> UICollectionView {
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: makeCollectionViewLayout())
        collectionView.accessibilityIdentifier = AccessibilityIdentifiers.Home.collectionView()
        collectionView.backgroundColor = .clear
        collectionView.register(HomeCell.self, forCellWithReuseIdentifier: HomeCell.reuseIdentifier)
        collectionView.delegate = self
        return collectionView
    }

    func makeCollectionViewLayout() -> UICollectionViewLayout {
        let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0), heightDimension: .estimated(44))
        let item = NSCollectionLayoutItem(layoutSize: itemSize)

        let groupSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0), heightDimension: .estimated(44))
        let group = NSCollectionLayoutGroup.horizontal(layoutSize: groupSize, subitems: [item])

        let section = NSCollectionLayoutSection(group: group)
        section.interGroupSpacing = 4

        section.contentInsets = NSDirectionalEdgeInsets(top: 0, leading: 16, bottom: 0, trailing: 16)

        return UICollectionViewCompositionalLayout(section: section)
    }

}

// MARK: - Data Source
private extension HomeViewController {

    func makeDataSource() -> DiffableDataSource {
        .init(collectionView: collectionView) { collectionView, indexPath, itemIdentifier in
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: HomeCell.reuseIdentifier, for: indexPath) as? HomeCell
            cell?.accessibilityIdentifier = AccessibilityIdentifiers.Home.collectionViewCell()
            cell?.configure(with: itemIdentifier.content)
            return cell
        }
    }
}

// MARK: - Update UI
private extension HomeViewController {

    func updateSnapshot() {
        var snapshot = NSDiffableDataSourceSnapshot<HomeSection, HomeItem>()

        if !viewModel.characters.list.isEmpty && viewModel.selectedFilter == .characters {
            snapshot.appendSections([.characters])
            snapshot.appendItems(viewModel.characters.list.map { HomeItem.character($0) }, toSection: .characters)
        }

        if !viewModel.locations.list.isEmpty && viewModel.selectedFilter == .locations {
            snapshot.appendSections([.locations])
            snapshot.appendItems(viewModel.locations.list.map { HomeItem.location($0) }, toSection: .locations)
        }

        if !viewModel.episodes.list.isEmpty && viewModel.selectedFilter == .episodes {
            snapshot.appendSections([.episodes])
            snapshot.appendItems(viewModel.episodes.list.map { HomeItem.episode($0) }, toSection: .episodes)
        }

        dataSource.apply(snapshot, animatingDifferences: true)
    }

    func updatePaginationButtons() {
        previousPageButton.isEnabled = viewModel.isPreviousPageEnabled
        nextPageButton.isEnabled = viewModel.isNextPageEnabled
    }

    func updateLoadingState() {
        viewModel.isLoading ? activityIndicator.startAnimating() : activityIndicator.stopAnimating()
    }

    func updateErrorAlert() {
        guard let error = viewModel.error else { return }

        let action: UIAlertAction
        switch error {
        case .fetchInitialPages:
            action = UIAlertAction(title: "Retry", style: .default) { [weak self] _ in
                self?.viewModel.clearError()

                Task {
                    await self?.viewModel.fetchAllInitialPages()
                }
            }
        case .fetchNextPage, .fetchPreviousPage:
            action = UIAlertAction(title: "OK", style: .default) { [weak self] _ in
                self?.viewModel.clearError()
            }
        }

        presentAlert(title: error.title, message: error.description, action: action)
    }

    func presentAlert(title: String, message: String, action: UIAlertAction) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(action)
        present(alert, animated: true)
    }
}

// MARK: - Collection View Delegate
extension HomeViewController: UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard let item = dataSource.itemIdentifier(for: indexPath) else { return }
        viewModel.selectItem(item.content)
    }
}

