//
//  Router.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 11/05/2026.
//

import SwiftUI

@MainActor
protocol RouterType {
    func showDetail(item: HomeCellItemType)
    func goBack()
}

@MainActor
@Observable
final class Router: RouterType {
    var path: [HomeItem] = []

    func showDetail(item: HomeCellItemType) {
        if let character = item as? Character {
            path.append(.character(character))
        } else if let location = item as? Location {
            path.append(.location(location))
        } else if let episode = item as? Episode {
            path.append(.episode(episode))
        }
    }

    func goBack() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }
}
