//
//  ViewController.swift
//  Counter
//
//  Created by Артур on 06.12.26.
//

import UIKit

class ViewController: UIViewController {

 
    @IBOutlet weak var textСhanges: UITextView!
    
    @IBOutlet weak var counter: UILabel!
        override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
           textСhanges.text = "История изменений:"
        counter.text = "Значение счетчика : \(number) "
            // Это узнал от нейроки о скруглении углов
            textСhanges.layer.cornerRadius = 20
            textСhanges.clipsToBounds = true
            counter.layer.cornerRadius = 20
            counter.clipsToBounds = true
            // С нейронкой понял как применять дату и как еe  записывать. Весь остальной код писал я без применения и объяснений нейронки
            formater.dateFormat = "dd.MM.yyyy HH:mm"
    }
    var number = 0
    let formater = DateFormatter()

    @IBAction func plusButton(_ sender: Any) {
        number += 1
        counter.text = "Значение счетчика : \(number) "
        let time = Date()
        let textTime = formater.string(from: time)
        textСhanges.text += "\n[\(textTime)]\nЗначение изменено на +1"
    }
    
    @IBAction func minusButton(_ sender: Any) {
        if number > 0 {
            number -= 1
            counter.text = "Значение счетчика : \(number) "
            let time = Date()
            let textTime = formater.string(from: time)
            
            textСhanges.text += "\n[\(textTime)]\nЗначение изменено на -1"
        } else {
            let time = Date()
            let textTime = formater.string(from: time)
            
            textСhanges.text += "\n[\(textTime)]\nПопытка уменьшить значение счётчика ниже 0"
        }
        
    }
    
    
    @IBAction func acButton(_ sender: Any) {
        number = 0
        counter.text = "Значение счетчика:\(number)"
        let time = Date()
        let textTime = formater.string(from: time)
        textСhanges.text += "\n[\(textTime)]\nЗначение сброшено"
    }
    
    
    
    
    
    
    
}

