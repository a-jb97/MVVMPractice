//
//  SceneDelegate.swift
//  MVVMPractice
//
//  Created by 전민돌 on 2/10/26.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?


    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = (scene as? UIWindowScene) else { return }
        
        window = UIWindow(windowScene: windowScene)
        
        let tabBarController = UITabBarController()
        
        let WordCountVC = WordCountViewController()
        let currencyVC = CurrencyViewController()
        let discountVC = DiscountViewController()
        let passwordStrengthVC = PasswordStrengthViewController()
        let bmiVC = BMIViewController()
        
        WordCountVC.tabBarItem = UITabBarItem(title: "WordCount", image: nil, tag: 0)
        currencyVC.tabBarItem = UITabBarItem(title: "Currency", image: nil, tag: 1)
        discountVC.tabBarItem = UITabBarItem(title: "Discount", image: nil, tag: 2)
        passwordStrengthVC.tabBarItem = UITabBarItem(title: "Password", image: nil, tag: 3)
        bmiVC.tabBarItem = UITabBarItem(title: "BMI", image: nil, tag: 4)
        
        tabBarController.viewControllers = [WordCountVC, currencyVC, discountVC, passwordStrengthVC, bmiVC]
        
        window?.rootViewController = UINavigationController(rootViewController: tabBarController)
        
        window?.makeKeyAndVisible()
    }

    func sceneDidDisconnect(_ scene: UIScene) {
        // Called as the scene is being released by the system.
        // This occurs shortly after the scene enters the background, or when its session is discarded.
        // Release any resources associated with this scene that can be re-created the next time the scene connects.
        // The scene may re-connect later, as its session was not necessarily discarded (see `application:didDiscardSceneSessions` instead).
    }

    func sceneDidBecomeActive(_ scene: UIScene) {
        // Called when the scene has moved from an inactive state to an active state.
        // Use this method to restart any tasks that were paused (or not yet started) when the scene was inactive.
    }

    func sceneWillResignActive(_ scene: UIScene) {
        // Called when the scene will move from an active state to an inactive state.
        // This may occur due to temporary interruptions (ex. an incoming phone call).
    }

    func sceneWillEnterForeground(_ scene: UIScene) {
        // Called as the scene transitions from the background to the foreground.
        // Use this method to undo the changes made on entering the background.
    }

    func sceneDidEnterBackground(_ scene: UIScene) {
        // Called as the scene transitions from the foreground to the background.
        // Use this method to save data, release shared resources, and store enough scene-specific state information
        // to restore the scene back to its current state.
    }


}

