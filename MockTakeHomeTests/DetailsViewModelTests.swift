//
//  DetailsViewModelTests.swift
//  MockTakeHome
//
//  Created by Joe Quesne on 20/02/2026.
//

import Testing
@testable import MockTakeHome
import Foundation

@MainActor
struct DetailsViewModelTests {

    private let characterMock = Character.mock1
    private let locationMock = Location.mock1
    private let episodeMock = Episode.mock1

    @Test func testCharacterTitle() {
        let sut = DetailsViewModel(item: .character(characterMock))
        #expect(sut.title == characterMock.name)
    }

    @Test func testCharacterImageUrl() {
        let sut = DetailsViewModel(item: .character(characterMock))
        #expect(sut.imageUrl?.absoluteString == characterMock.image)
    }

    @Test func testCharacterRows() {
        let sut = DetailsViewModel(item: .character(characterMock))
        #expect(sut.rows.count == 5)
        #expect(sut.rows[0].label == "Status:" && sut.rows[0].value == characterMock.status)
        #expect(sut.rows[1].label == "Species:" && sut.rows[1].value == characterMock.species)
        #expect(sut.rows[2].label == "Gender:" && sut.rows[2].value == characterMock.gender)
        #expect(sut.rows[3].label == "Origin:" && sut.rows[3].value == characterMock.origin.name)
        #expect(sut.rows[4].label == "Location:" && sut.rows[4].value == characterMock.location.name)
    }

    @Test func testLocationTitle() {
        let sut = DetailsViewModel(item: .location(locationMock))
        #expect(sut.title == locationMock.name)
    }

    @Test func testLocationImageUrl() {
        let sut = DetailsViewModel(item: .location(locationMock))
        #expect(sut.imageUrl == nil)
    }

    @Test func testLocationRows() {
        let sut = DetailsViewModel(item: .location(locationMock))
        #expect(sut.rows.count == 2)
        #expect(sut.rows[0].label == "Type:" && sut.rows[0].value == locationMock.type)
        #expect(sut.rows[1].label == "Dimension:" && sut.rows[1].value == locationMock.dimension)
    }

    @Test func testEpisodeTitle() {
        let sut = DetailsViewModel(item: .episode(episodeMock))
        #expect(sut.title == episodeMock.name)
    }

    @Test func testEpisodeImageUrl() {
        let sut = DetailsViewModel(item: .episode(episodeMock))
        #expect(sut.imageUrl == nil)
    }

    @Test func testEpisodeRows() {
        let sut = DetailsViewModel(item: .episode(episodeMock))
        #expect(sut.rows.count == 2)
        #expect(sut.rows[0].label == "Air Date:" && sut.rows[0].value == episodeMock.airDate)
        #expect(sut.rows[1].label == "Episode:" && sut.rows[1].value == episodeMock.episode)
    }
}
