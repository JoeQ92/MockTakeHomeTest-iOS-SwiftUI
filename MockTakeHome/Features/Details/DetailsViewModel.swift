//
//  DetailsViewModel.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 18/02/2026.
//

import Foundation

struct DetailRow: Identifiable {
    let id = UUID()
    var label: String
    var value: String
}

final class DetailsViewModel {
    let title: String
    let imageUrl: URL?
    let rows: [DetailRow]

    init(item: HomeItem) {
        title = item.title

        switch item {
        case .character(let character):
            imageUrl = URL(string: character.image)
            rows = [
                DetailRow(label: "Status:", value: character.status),
                DetailRow(label: "Species:", value: character.species),
                DetailRow(label: "Gender:", value: character.gender),
                DetailRow(label: "Origin:", value: character.origin.name),
                DetailRow(label: "Location:", value: character.location.name)
            ]
        case .location(let location):
            imageUrl = nil
            rows = [
                DetailRow(label: "Type:", value: location.type),
                DetailRow(label: "Dimension:", value: location.dimension)
            ]
        case .episode(let episode):
            imageUrl = nil
            rows = [
                DetailRow(label: "Air Date:", value: episode.airDate),
                DetailRow(label: "Episode:", value: episode.episode)
            ]

        }
    }
}
