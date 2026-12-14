//
//  TabBarViewController.swift
//  OzinsheDemo
//
//  Created by Садыбек Мырзалиев on 29.11.2026.
//

import UIKit
import SnapKit

class TabBarViewController: UITabBarController {

    override func viewDidLoad() {
        super.viewDidLoad()

        setupTabs()
    }
    
    func setupTabs() {
        
        let homeVC = HomeViewController()
        let searchVC = SearchViewController()
        let favouriteVC = FavouriteViewController()
        let profileVC = ProfileViewController()
        
        
        
        
        homeVC.tabBarItem = UITabBarItem(title: "", image: UIImage(named: "Home"), selectedImage: UIImage(named: "HomeSelected"))
        
        
        searchVC.tabBarItem = UITabBarItem(title: "", image: UIImage(named: "Search"), selectedImage: UIImage(named: "SearchSelected"))
        
        
        favouriteVC.tabBarItem = UITabBarItem(title: "", image: UIImage(named: "Favourite"), selectedImage: UIImage(named: "FavoriteSelected"))
        
        
        profileVC.tabBarItem = UITabBarItem(title: "", image: UIImage(named: "Profile"), selectedImage: UIImage(named: "ProfileSelected"))
        
        let profileNavController = UINavigationController(rootViewController: profileVC)
        let homeNavController = UINavigationController(rootViewController: homeVC)
        let favotireNavController = UINavigationController(rootViewController: favouriteVC)
        let searchNavController = UINavigationController(rootViewController: searchVC)

        
        setViewControllers([homeNavController,searchNavController,favotireNavController, profileNavController],  animated: true)
        

    }
    

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
