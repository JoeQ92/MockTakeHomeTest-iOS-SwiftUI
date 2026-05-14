//
//  AccessibilityIdentifiers.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 20/02/2026.
//

import Foundation

enum AccessibilityIdentifiers {
    enum Home: String {
        case list = "HomeList"
        case filter = "HomeFilter"
        case nextButton = "HomeNextButton"
        case previousButton = "HomePreviousButton"

        func callAsFunction() -> String {
            rawValue
        }
    }
}
