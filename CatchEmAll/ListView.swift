//
//  ContentView.swift
import SwiftUI

// ListView still has no functions of its own. It shows what the ViewModel holds, and tells the ViewModel what the user did.
struct ListView: View {
    @State private var viewModel = ListViewModel() // @State keeps this one ListViewModel for as long as ListView is on screen
    @State private var searchText = "" // what the user typed in the search field

    var searchResults: [Creature] {
        if searchText.isEmpty {
            return viewModel.creatures
        }
        // filter makes a new array that keeps only the items for which the code in { } returns true
        return viewModel.creatures.filter { creature in
            return creature.name.localizedStandardContains(searchText)
        }
    }
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(searchResults) { creature in
                    NavigationLink {
                        DetailView(creature: creature)
                    } label: {
                        Text(creature.name.capitalized)
                            .font(.title2)
                    }
                    .task { // runs each time this row appears on screen
                        await viewModel.loadNextIfNeeded(creature)
                    }
                }
            }
            .listStyle(.plain)
            .navigationTitle("Pokemon")
            .navigationSubtitle("\(viewModel.creatures.count) of \(viewModel.count) creatures")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Load All", systemImage: "tray.and.arrow.down") {
                        Task {
                            await viewModel.loadAll()
                        }
                    }
                    .disabled(viewModel.isLoading || viewModel.urlString.isEmpty) // nothing to do while a page is loading, or when we have them all
                }
            }
            .searchable(text: $searchText, prompt: "Search the creatures loaded so far")
            .overlay { // a view drawn on top of the List
                if viewModel.isLoading {
                    ProgressView()
                        .controlSize(.extraLarge)
                        .tint(.red)
                }
            }
        }
        .task { // runs when ListView first appears, and its code is allowed to wait (await)
            await viewModel.getData()
        }
    }
}

#Preview {
    ListView()
}
