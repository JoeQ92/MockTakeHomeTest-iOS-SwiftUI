//
//  TestData.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 20/02/2026.
//

import Foundation

/*
   File includes App and UI Test targets so all the model objects (e.g Character, LocationReference etc.)
   do not need to be given UI Test targets just so the UITests can reference properties in the mocks (e.g. name)
*/
nonisolated enum TestData {
    enum Character1 {
        static let name = "Rick Sanchez"
    }
    enum Character2 {
        static let name = "Morty Smith"
    }

    enum Location1 {
        static let name = "Earth (C-137)"
    }
    enum Location2 {
        static let name = "Citadel of Ricks"
    }

    enum Episode1 {
        static let name = "Pilot"
    }
    enum Episode2 {
        static let name = "Lawnmower Dog"
    }
}
