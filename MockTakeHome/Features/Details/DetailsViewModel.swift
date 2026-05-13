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

protocol DetailsViewModelType {
    var title: String { get }
    var imageUrl: URL? { get }
    var rows: [DetailRow] { get }
}

final class DetailsViewModel: DetailsViewModelType {
    let title: String
    let imageUrl: URL?
    let rows: [DetailRow]

    init(item: HomeCellItemType) {
        title = item.title

        if let character = item as? Character {
            imageUrl = URL(string: character.image)
            rows = [
                DetailRow(label: "Status:", value: character.status),
                DetailRow(label: "Species:", value: character.species),
                DetailRow(label: "Gender:", value: character.gender),
                DetailRow(label: "Origin:", value: character.origin.name),
                DetailRow(label: "Location:", value: character.location.name)
            ]
        } else if let location = item as? Location {
            imageUrl = nil
            rows = [
                DetailRow(label: "Type:", value: location.type),
                DetailRow(label: "Dimension:", value: location.dimension)
            ]
        } else if let episode = item as? Episode {
            imageUrl = nil
            rows = [
                DetailRow(label: "Air Date:", value: episode.airDate),
                DetailRow(label: "Episode:", value: episode.episode)
            ]
        } else {
            imageUrl = nil
            rows = []
        }
    }
}
