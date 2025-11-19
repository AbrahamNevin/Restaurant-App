//
//  DataStore.swift
//  RestaurantApp
//
//  Created by SDC-USER on 18/11/25.
//

//create the data store type

//Data store is something like a database
//there cannot be more than one data store

import Foundation
class DataStore {
    private var restaurants: [Restaurant] = []
    
    func getRestaurants() -> [Restaurant] {
        return restaurants
    }
    init() {
        loadSampleData()
    }
    
    func loadSampleData() {
        let sampleData: [Restaurant] = [
            Restaurant(id: UUID(), name: "California Kitchen", location: Location(latitude: 0.0, longitude: 0.0), address:"Pune", rating: 5.0, reviews: [], images: ["all_american_diner_dining"], cuisine: [.american]),
            Restaurant(id: UUID(), name: "Italian Kitchen", location: Location(latitude: 0.0, longitude: 0.0), address:"Pune", rating: 5.0, reviews: [], images: ["buffalo_wings"], cuisine: [.italian]),
            Restaurant(id: UUID(), name: "Mumbai Kitchen", location: Location(latitude: 0.0, longitude: 0.0), address:"Pune", rating: 5.0, reviews: [], images: ["aztec_kitchen_exterior"], cuisine: [.japanese])]
        self.restaurants = sampleData
    }
    
}
