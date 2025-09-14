import Foundation
import SwiftUI

func IconMode() {
    let appearance = UITabBarAppearance()
    appearance.configureWithOpaqueBackground()
    appearance.backgroundColor = UIColor.black
    
    appearance.stackedLayoutAppearance.normal.iconColor = UIColor.lightGray
    appearance.stackedLayoutAppearance.normal.titleTextAttributes = [
        .foregroundColor: UIColor.lightGray
    ]
    
    appearance.stackedLayoutAppearance.selected.iconColor = UIColor.white
    appearance.stackedLayoutAppearance.selected.titleTextAttributes = [
        .foregroundColor: UIColor.white
    ]
    
    UITabBar.appearance().standardAppearance = appearance
    
    if #available(iOS 15.0, *) {
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }
}
