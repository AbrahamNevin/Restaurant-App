//
//  model.swift
//  RestaurantApp
//
//  Created by SDC-USER on 18/11/25.
//
import Foundation

struct Location {
    var latitude: Double
    var longitude: Double
}

enum CuisineType {
    case Chinese, italian, japanese, thai, american, french, southIndian, northIndian
}

struct Restaurant {
    var id: UUID
    var name: String
    var location: Location
    var address: String
    var rating: Double
    var reviews: [String]
    var images: [String]
    var cuisine: [CuisineType]
}
