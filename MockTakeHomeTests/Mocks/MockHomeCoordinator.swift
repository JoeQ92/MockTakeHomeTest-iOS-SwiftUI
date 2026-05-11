//
//  MockHomeCoordinator.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 19/02/2026.
//

final class MockHomeCoordinator: HomeCoordinatorType {
    var selectedItem: HomeCellItemType?

    func showDetail(item: HomeCellItemType) {
        selectedItem = item
    }
}
