//
//  InGameViewController.swift
//  PixelWorld
//
//  Created by Nguyen Trung Hung on 3/3/25.
//

import UIKit

class InGameViewController: UIViewController {

    var character: Character!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        print(character.factionName ?? "N/A")
    }
}
