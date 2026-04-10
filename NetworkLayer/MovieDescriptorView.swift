//
//  ContentView.swift
//  NetworkLayer
//
//  Created by Shubham on 10/04/26.
//

import SwiftUI

struct MovieDescriptorView: View {
    
    let movie: MovieDescriptionModel
    
    var body: some View {
        HStack(alignment: .top, spacing: 16) {
            
            // Poster
            AsyncImage(url: URL(string: movie.description.first?.imgPoster ?? "")!) { image in
                image
                    .resizable()
                    .scaledToFill()
            } placeholder: {
                ZStack {
                    Color.gray.opacity(0.2)
                    ProgressView()
                }
            }
            .frame(width: 100, height: 150)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            
            // Details
            VStack(alignment: .leading, spacing: 8) {
                
                // Title
                Text(movie.description.first?.title ?? "")
                    .font(.headline)
                    .lineLimit(2)
                
                // Rating
                HStack(spacing: 4) {
                    Image(systemName: "star.fill")
                        .foregroundColor(.yellow)
                    Text(String(format: "%.1f", movie.description.first?.rank ?? "0"))
                        .font(.subheadline)
                }
                
                // Genres
                Text(movie.description.first?.actors ?? "Mohan Agashe, Shantanu Gangane")
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                // Overview
                Text(movie.description.first?.imdbID ?? "145435")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(3)
                
                Spacer()
            }
        }
        .padding()
    }
}

struct MovieDescriptorView_Previews: PreviewProvider {
    static var previews: some View {
        
        let movies: [MovieDescriptionModel.Description] = [
            MovieDescriptionModel.Description(
                title: "Dhurandhar",
                year: 2015,
                imdbID: "tt4695284",
                rank: 145435,
                actors: "Mohan Agashe, Shantanu Gangane",
                aka: "Dhurandhar Bhatawdekar (2015) ",
                imdbURL: "https://imdb.com/title/tt4695284",
                imdbIv: "https://IMDb.iamidiotareyoutoo.com/title/tt4695284",
                imgPoster: "https://m.media-amazon.com/images/M/MV5BMjFmYzFiZjktZmZjZS00NzIxLWI5M2UtY2ZkMjAyODJlY2UwXkEyXkFqcGc@._V1_.jpg",
                photoWidth: 452,
                photoHeight: 678
             )
        ]
        
        MovieDescriptorView(movie: MovieDescriptionModel(ok: true,
                                                         description: movies, errorCode: 200)
        )
        .previewLayout(.sizeThatFits)
    }
}
