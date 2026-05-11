//
//  CoordinatorType.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 11/02/2026.
//

import UIKit

protocol CoordinatorType: AnyObject {
    var childCoordinators: [CoordinatorType] { get set }
    var navigationController: UINavigationController { get set }

    func start()
}

extension CoordinatorType {
    func childDidFinish<T: CoordinatorType>(_ type: T.Type) {
        guard let index = childCoordinators.firstIndex(where: { $0 is T }) else {
            return
        }
        childCoordinators.remove(at: index)
    }

    func removeAllChildrenExcept<T: CoordinatorType>(_ type: T.Type) {
        childCoordinators = childCoordinators.filter { coordinator in
            if coordinator is T {
                return true
            } else {
                return false
            }
        }
    }
}
