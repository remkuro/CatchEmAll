//
//  DetailView.swift
//  CatchEmAll
//
//  Created by Melonie Chiu on 12/1/26.
//njnjjn

import SwiftUI

// DetailView draws the screen. The height, weight, and picture address are in DetailViewModel.swift.
struct DetailView: View {
    let creature: Creature // passed in by ListView. It holds the name and the web address of the details.
    @State private var viewModel = DetailViewModel()

    var body: some View {
        VStack(alignment: .leading, spacing: 3) {
            Text(creature.name.capitalized)
                .font(Font.custom("Avenir Next Condensed", size: 60))
                .bold()
                .minimumScaleFactor(0.5)
                .lineLimit(1)

            Rectangle()
                .fill(.gray)
                .frame(height: 1)
                .padding(.bottom)

            HStack {
                // URL(string:) is nil while imageURL is "". AsyncImage shows its placeholder until it has an image.
                AsyncImage(url: URL(string: viewModel.imageURL)) { image in
                    image
                        .resizable()
                        .scaledToFit()
                } placeholder: {
                    ProgressView()
                }
                .frame(width: 120, height: 120)
                .background(.white)
                .clipShape(.rect(cornerRadius: 16))
                .shadow(radius: 8, x: 5, y: 5)
                .overlay {
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(.gray.opacity(0.5), lineWidth: 1)
                }
                .padding(.trailing)

                VStack(alignment: .leading) {
                    HStack(alignment: .top) {
                        Text("Height:")
                            .font(.title2)
                            .bold()
                            .foregroundStyle(.red)
                        Text("\(viewModel.height.formatted()) m")
                            .font(.largeTitle)
                            .bold()
                    }
                    HStack(alignment: .top) {
                        Text("Weight:")
                            .font(.title2)
                            .bold()
                            .foregroundStyle(.red)
                        Text("\(viewModel.weight.formatted()) kg")
                            .font(.largeTitle)
                            .bold()
                    }
                }
            }

            Spacer()
        }
        .padding()
        .task { // runs when DetailView appears
            await viewModel.getData(for: creature)
        }
    }
}

#Preview {
    NavigationStack {
        DetailView(creature: Creature(name: "bulbasaur", url: "https://pokeapi.co/api/v2/pokemon/1/"))
    }
}
