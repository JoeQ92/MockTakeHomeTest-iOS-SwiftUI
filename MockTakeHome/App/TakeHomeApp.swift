//
//  TakeHomeApp.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 11/05/2026.
//

import SwiftUI

@main
struct TakeHomeApp: App {
    @State private var router = Router()

    var body: some Scene {
        WindowGroup {
            RootNavigationView(router: router)
        }
    }
}

private struct RootNavigationView: View {
    var router: Router
    @State private var homeViewModel: HomeViewModel

    init(router: Router) {
        self.router = router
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
        self._homeViewModel = State(initialValue: HomeViewModel(router: router, rickMortyService: service))
    }

    var body: some View {
        @Bindable var router = router
        NavigationStack(path: $router.path) {
            HomeViewRepresentable(viewModel: homeViewModel)
                .navigationTitle("Rick and Morty Explorer")
                .navigationBarTitleDisplayMode(.inline)
                .navigationDestination(for: HomeItem.self) { item in
                    let detailsViewModel = DetailsViewModel(item: item.content)
                    DetailsViewRepresentable(viewModel: detailsViewModel)
                        .navigationTitle(detailsViewModel.title)
                }
        }
    }
}

private struct HomeViewRepresentable: UIViewControllerRepresentable {
    let viewModel: HomeViewModel

    func makeUIViewController(context: Context) -> HomeViewController {
        HomeViewController(viewModel: viewModel)
    }

    func updateUIViewController(_ uiViewController: HomeViewController, context: Context) {}
}

private struct DetailsViewRepresentable: UIViewControllerRepresentable {
    let viewModel: DetailsViewModel

    func makeUIViewController(context: Context) -> DetailsViewController {
        DetailsViewController(viewModel: viewModel)
    }

    func updateUIViewController(_ uiViewController: DetailsViewController, context: Context) {}
}

