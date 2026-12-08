//
//  RelationshipPlanetViewController.swift
//  Neves
//
//  Created by aa on 2021/8/30.
//

import UIKit

class RelationshipPlanetViewController: TestBaseViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let universeView = UniverseView()
        universeView.jp_y = PortraitScreenHeight - DiffTabBarH - universeView.jp_height - 80
        view.addSubview(universeView)
    }
    
}
