//
//  MockRouter.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 11/05/2026.
//

final class MockRouter: RouterType {
    var selectedItem: HomeCellItemType?

    func showDetail(item: HomeCellItemType) {
        selectedItem = item
    }

    func goBack() {}
}
