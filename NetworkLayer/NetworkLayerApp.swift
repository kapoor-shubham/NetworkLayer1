//
//  NetworkLayerApp.swift
//  NetworkLayer
//
//  Created by Shubham on 10/04/26.
//

import SwiftUI

@main
struct MovieApp: App {
    var body: some Scene {
        WindowGroup {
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
        }
    }
}
