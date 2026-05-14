//
//  MockRouter.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 11/05/2026.
//

final class MockRouter: RouterType {
    var selectedItem: HomeItem?

    func showDetail(item: HomeItem) {
        selectedItem = item
    }

    func goBack() {}
}
