//
//  DetailViewModel.swift
//  CatchEmAll
//
//  Created by Melonie Chiu on 12/1/26.
//

import Foundation
import Observation

// The ViewModel for DetailView: DetailView -> DetailViewModel.
// It holds what the detail screen shows, and makes the second API call to get it.
@Observable
class DetailViewModel {
    var height = 0.0 // in meters
    var weight = 0.0 // in kilograms
    var imageURL = "" // the web address of the creature's picture ("" until the details arrive)

    // A second API call: get the details for one creature. DetailView hands in the creature that was tapped.
    func getData(for creature: Creature) async {
        print("🕸 Getting \(creature.url)")
        do {
            let detail = try await APIClient.fetch(CreatureDetail.self, from: creature.url)
            height = Double(detail.height) / 10 // the API sends decimetres. 10 decimetres = 1 meter.
            weight = Double(detail.weight) / 10 // the API sends hectograms. 10 hectograms = 1 kilogram.
            imageURL = detail.sprites.other.officialArtwork.front_default ?? "" // "" when the JSON holds null for the picture
        } catch {
            print("😡 ERROR: Could not get details for \(creature.name). \(error.localizedDescription)")
        }
    }
}
