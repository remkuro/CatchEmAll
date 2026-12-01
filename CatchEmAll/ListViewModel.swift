//
//  ListViewModel.swift
//  CatchEmAll
//
//  Created by Melonie Chiu on 11/30/26.
//

import Foundation
import Observation

// PART 6: the ViewModel learns to get the NEXT page, to report that it is loading, and to load every page.
@Observable
class ListViewModel {
    var creatures: [Creature] = [] // every creature we have so far
    var urlString = "https://pokeapi.co/api/v2/pokemon" // the web address of the NEXT page to get. "" means there are no more pages.
    var count = 0 // how many creatures the API says it has in all
    var isLoading = false // true while a page is on its way

    // Get the next page of creatures and add it to the array.
    // async means "this function is allowed to wait." Call it with await.
    func getData() async {
        guard !isLoading else {
            return // a page is already on its way, so do not ask for it twice
        }
        guard !urlString.isEmpty else {
            return // "" means we already have the last page
        }
        isLoading = true
        print("🕸 Getting \(urlString)")
        do {
            let page = try await APIClient.fetch(CreaturePage.self, from: urlString)
            count = page.count
            urlString = page.next ?? "" // next is null (nil) on the last page
            creatures += page.results // add this page's creatures to the ones we already have
        } catch {
            isLoading = false
            print("😡 ERROR: Could not get creatures from \(urlString). \(error.localizedDescription)")
        }
        isLoading = false
    }

    // ListView calls this each time a row appears. If that row is the last creature we have, get the next page.
    func loadNextIfNeeded(_ creature: Creature) async {
        guard creature.id == creatures.last?.id else {
            return // not the last row, which is normal, so no error message
        }
        await getData()
    }

    // Keep getting pages until there are no more.
    func loadAll() async {
        while !urlString.isEmpty {
            let countBefore = creatures.count
            await getData()
            if creatures.count == countBefore {
                return // this page added nothing, so something went wrong. Stop, or the loop would never end.
            }
        }
    }
}
