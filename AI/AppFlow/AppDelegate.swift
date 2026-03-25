//
//  AppDelegate.swift
//  AI
//
//  Created by apple on 14/03/26.
//

import UIKit
import Firebase

class AppDelegate: NSObject, UIApplicationDelegate {
    
    // This function is called when the app finishes launching
    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil) -> Bool {
        
        // Configure Firebase
        FirebaseApp.configure()
        
        // Additional setup if needed
        print("Firebase configured successfully")
        
        return true
    }
}
