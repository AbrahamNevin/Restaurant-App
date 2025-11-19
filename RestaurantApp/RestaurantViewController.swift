//
//  ViewController.swift
//  RestaurantApp
//
//  Created by SDC-USER on 18/11/25.
//

import UIKit

class RestaurantViewController: UIViewController, UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        // return the count of restaurants
        dataStore.getRestaurants().count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        // create  a cell
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "restaurant_cell", for: indexPath)
        guard let restaurantCell = cell as? RestaurantCollectionViewCell else {
            return cell
        }
        let restaurant = dataStore.getRestaurants()[indexPath.row]
        restaurantCell.configureCell(restaurant: restaurant)
        return cell
    }
    

    var dataStore: DataStore = DataStore()
    
    @IBOutlet weak var restaurantCollectionView: UICollectionView!
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        dataStore.getRestaurants()
        
        // downcast the UICollectionVIewLAyout to UICollectionViewFLowLayout
        
        if let flowLayout = restaurantCollectionView.collectionViewLayout as? UICollectionViewFlowLayout {
            //incase if you want to use item size property, you havee to disable self sizing
            flowLayout.estimatedItemSize = .zero
            
            // set the item size for flow layout
            flowLayout.itemSize = CGSize(width: view.frame.width - 50, height: 200)
            
               
            
            // view.frame.width=> same as the size of the device of the user
        }
//        restaurantCollectionView.contentInset.left = 16
//    restaurantCollectionView.contentInset.right = 16
        restaurantCollectionView.contentInset = UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 16)
        // tell the collection view who the data source is
        restaurantCollectionView.dataSource = self
    }


}

