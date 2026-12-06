//
//  ViewController.swift
//  Counter
//
//  Created by Артур on 06.12.26.
//

import UIKit

class ViewController: UIViewController {

 
    
    @IBOutlet weak var counter: UILabel!
        override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
           
        counter.text = "Значение счетчика : \(number) "
    }
    var number = 0

    @IBAction func plusButton(_ sender: Any) {
        print("Нажатие")
        number += 1
        counter.text = " Значение счетчика: \(number)"
    }
   

}

