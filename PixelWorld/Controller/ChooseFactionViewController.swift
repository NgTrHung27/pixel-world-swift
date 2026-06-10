//
//  ChooseFactionViewController.swift
//  PixelWorld
//
//  Created by Nguyen Trung Hung on 3/3/25.
//

import UIKit

class ChooseFactionViewController: UIViewController {
    @IBOutlet weak var startGameBtn: CustomButton!
    @IBOutlet weak var magicianLabel: UILabel!
    @IBOutlet weak var armorLabel: UILabel!

    var character: Character!
    override func viewDidLoad() {
        super.viewDidLoad()
        magicianLabel.isUserInteractionEnabled = true
        magicianLabel.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(magicianTapped)))
            
        armorLabel.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(armorTapped)))
        character = Character()
    }
    
    @objc func magicianTapped(){
        selectFactionName(name: "Magician")
    }
    @objc func armorTapped(){
        selectFactionName(name: "Armor")
    }
    func selectFactionName(name:  String){
        character.factionName = name
        startGameBtn.isEnabled = true
    }

    @IBAction func onStartGamePressed(_ sender: Any) {
        performSegue(withIdentifier: "inGameSeque", sender: self)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if let navVC = segue.destination as? UINavigationController,
           let inGameVC = navVC.topViewController as? InGameViewController {
            inGameVC.character = character
        } else if let inGameVC = segue.destination as? InGameViewController {
            inGameVC.character = character
        } else {
            print("False - Không thể cast sang InGameViewController")
            print("Destination class: \(segue.destination)") // In ra để debug
        }
    }
}
