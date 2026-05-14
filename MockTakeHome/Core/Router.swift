//
//  Router.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 11/05/2026.
//

import SwiftUI

@MainActor
protocol RouterType {
    func showDetail(item: HomeItem)
    func goBack()
}

@MainActor
@Observable
final class Router: RouterType {
    var path: [HomeItem] = []

    func showDetail(item: HomeItem) {
        path.append(item)
    }

    func goBack() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }
}
