//
//  MovieDescriptionModel.swift
//  NetworkLayer
//
//  Created by Shubham on 10/04/26.
//

import Foundation

// MARK: - MovieDescriptionModel
struct MovieDescriptionModel: Codable {
    let ok: Bool
    let description: [Description]
    let errorCode: Int
    
    enum CodingKeys: String, CodingKey {
        case ok, description
        case errorCode = "error_code"
    }
    
    // MARK: - Description
    struct Description: Codable {
        let title: String
        let year: Int?
        let imdbID: String
        let rank: Int
        let actors, aka: String
        let imdbURL, imdbIv: String
        let imgPoster: String?
        let photoWidth, photoHeight: Int?
        
        enum CodingKeys: String, CodingKey {
            case title = "#TITLE"
            case year = "#YEAR"
            case imdbID = "#IMDB_ID"
            case rank = "#RANK"
            case actors = "#ACTORS"
            case aka = "#AKA"
            case imdbURL = "#IMDB_URL"
            case imdbIv = "#IMDB_IV"
            case imgPoster = "#IMG_POSTER"
            case photoWidth = "photo_width"
            case photoHeight = "photo_height"
        }
    }
}
