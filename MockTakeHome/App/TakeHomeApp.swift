//
//  TakeHomeApp.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 11/05/2026.
//

import SwiftUI

@main
struct TakeHomeApp: App {
    var body: some Scene {
        WindowGroup {
            HomeCoordinatorView()
        }
    }
}

private struct HomeCoordinatorView: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> UINavigationController {
        let navigationController = UINavigationController()

        let service: RickMortyServiceType
        #if DEBUG
        if ProcessInfo.processInfo.arguments.contains("-useMockData") {
            service = MockRickMortyService()
        } else {
            service = RickMortyService()
        }
        #else
        service = RickMortyService()
        #endif

        let coordinator = HomeCoordinator(navigationController: navigationController, rickMortyService: service)
        coordinator.start()

        return navigationController
    }

    func updateUIViewController(_ uiViewController: UINavigationController, context: Context) {}
}
