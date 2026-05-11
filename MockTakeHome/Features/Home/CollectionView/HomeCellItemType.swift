//
//  HomeCellItemType.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 15/02/2026.
//

import Foundation

protocol HomeCellItemType {
    var title: String { get }
}

extension Character: HomeCellItemType {
    var title: String { name }
}

extension Location: HomeCellItemType {
    var title: String { name }
}

extension Episode: HomeCellItemType {
    var title: String { name }
}
