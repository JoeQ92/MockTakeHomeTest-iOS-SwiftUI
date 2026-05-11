//
//  HomeCoordinator.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 11/02/2026.
//

import UIKit

protocol HomeCoordinatorType {
    func showDetail(item: HomeCellItemType)
}

final class HomeCoordinator: CoordinatorType, HomeCoordinatorType {
    var navigationController: UINavigationController
    let rickMortyService: RickMortyServiceType

    var childCoordinators: [CoordinatorType] = []

    init(navigationController: UINavigationController, rickMortyService: RickMortyServiceType = RickMortyService()) {
        self.navigationController = navigationController
        self.rickMortyService = rickMortyService
    }

    func start() {
        let viewModel = HomeViewModel(coordinator: self, rickMortyService: rickMortyService)
        let viewController = HomeViewController(viewModel: viewModel)
        navigationController.pushViewController(viewController, animated: false)
    }

    func showDetail(item: HomeCellItemType) {
        let viewModel = DetailsViewModel(item: item)
        let viewController = DetailsViewController(viewModel: viewModel)
        navigationController.pushViewController(viewController, animated: true)
    }
}
