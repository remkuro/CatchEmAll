//
//  CreatureDetail.swift
//  CatchEmAll
//
//  Created by Melonie Chiu on 11/30/26.
//

import Foundation

struct CreatureDetail: Codable {
    var height: Int
    var weight: Int
    var sprites: Sprites
}

struct Sprites: Codable {
    var other: OtherSprites
}

struct OtherSprites: Codable {
    var officialArtwork: OfficialArtwork

    enum CodingKeys: String, CodingKey {
        case officialArtwork = "official-artwork"
    }
}

struct OfficialArtwork: Codable {
    var front_default: String?
}
