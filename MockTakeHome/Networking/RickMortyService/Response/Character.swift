//
//  Character.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 12/02/2026.
//

import Foundation

struct CharacterResponse: Decodable, Hashable, Sendable {
    let info: Info
    let results: [Character]
}

struct Info: Decodable, Hashable, Sendable {
    let count: Int
    let pages: Int
    let next: String?
    let prev: String?
}

nonisolated struct Character: Decodable, Hashable, Sendable {
    let id: Int
    let name: String
    let status: String
    let species: String
    let type: String
    let gender: String
    let origin: LocationReference
    let location: LocationReference
    let image: String
    let episode: [String]
    let url: String
    let created: Date
}

nonisolated struct LocationReference: Decodable, Hashable, Sendable {
    let name: String
    let url: String
}

extension Info {
    var prevInt: Int? {
        getPageNumber(urlString: prev)
    }
    var nextInt: Int? {
        getPageNumber(urlString: next)
    }

    func getPageNumber(urlString: String?) -> Int? {
        guard let urlString else { return nil }
        guard let components = URLComponents(string: urlString) else { return nil }
        let pageValue = components.queryItems?.first(where: { $0.name == "page" })?.value
        return pageValue.flatMap { Int($0) }
    }

}
