//
//  ViewController.swift
//  FindPairs
//
//  Created by Serdaly Muhammed on 01.10.2025.
//

import UIKit


class ViewController: UIViewController {
    
    let allEmojis = ["🍎","🍌","🍇","🍉","🍓","🍒","🍑","🥝","🍍","🥑","🌸","🌻"]
    
    var emojis: [String] = []
    var revealed: [Bool] = [false, false, false, false]
    var selectedIndices: [Int] = []
    
    @IBOutlet weak var button0: UIButton!
    @IBOutlet weak var button1: UIButton!
    @IBOutlet weak var button2: UIButton!
    @IBOutlet weak var button3: UIButton!
    
    @IBOutlet weak var winLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        restartGame()
    }
    
    @IBAction func buttonTapped(_ sender: UIButton) {
        guard let index = [button0, button1, button2, button3].firstIndex(of: sender) else { return }
        handleTap(index: index)
    }
    
    func handleTap(index: Int) {
        if !revealed[index] {
            revealed[index] = true
            selectedIndices.append(index)
            updateUI()
            
            if selectedIndices.count == 3 {
                let first = selectedIndices[0]
                let second = selectedIndices[1]
                if emojis[first] != emojis[second] {
                    revealed[first] = false
                    revealed[second] = false
                }
                selectedIndices = [selectedIndices[2]]
                updateUI()
            }
            
            checkWin()
        }
    }
    
    func updateUI() {
        let buttons = [button0, button1, button2, button3]
        for i in 0..<4 {
            buttons[i]?.setTitle(revealed[i] ? emojis[i] : "", for: .normal)
        }
    }
    
    func checkWin() {
        if revealed.allSatisfy({ $0 }) {
            winLabel.isHidden = false
            winLabel.text = "🎉 You Win! 🎉"
        }
    }
    
    @IBAction func restartGame() {
        let chosen = allEmojis.shuffled().prefix(2)
        emojis = Array((chosen + chosen).shuffled())
        revealed = [false, false, false, false]
        selectedIndices.removeAll()
        
        winLabel.isHidden = true
        updateUI()
    }
}

