//
//  Creature.swift
//  CatchEmAll
//
//  Created by Melonie Chiu on 11/30/26.
//

import Foundation

struct CreaturePage: Codable { // Could call this anything, but it's our first struct
    var count: Int
    var next: String?
    var results: [Creature] // An array of our 2nd struct
}

struct Creature: Codable, Identifiable { // Could also call this anything
    let id = UUID().uuidString // makes things identifiable
    var name: String
    var url: String
    
    // CodingKeys lists the properties to read from the JSON.
    // id is left out, so JSONDecoder does not look for an "id" key.

    enum CodingKeys: CodingKey { // silences a warning since id doesn't come back from JSON
        case name
        case url
    }
}
