//
//  ViewController.swift
//  Counter
//
//  Created by Артур on 06.12.26.
//

import UIKit

// MARK: - Constants
private enum Constants {
    static let cornerRadius: CGFloat = 20
    static let dateFormat = "dd.MM.yyyy HH:mm"
}

final class ViewController: UIViewController {
    
    // MARK: - IBOutlets
    @IBOutlet private weak var historyTextView: UITextView!
    @IBOutlet private weak var counterLabel: UILabel!
    
    // MARK: - Private Properties
    private var counterValue = 0
    private let dateFormatter = DateFormatter()
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        historyTextView.text = "История изменений:"
        updateCounterLabel()
        historyTextView.layer.cornerRadius = Constants.cornerRadius
        historyTextView.clipsToBounds = true
        counterLabel.layer.cornerRadius = Constants.cornerRadius
        counterLabel.clipsToBounds = true
        dateFormatter.dateFormat = Constants.dateFormat
    }
    
    // MARK: - IBActions
    @IBAction private func increaseButtonTapped(_ sender: Any) {
        counterValue += 1
        updateCounterLabel()
        addHistoryEntry("Значение изменено на +1")
    }
    
    @IBAction  private func decreaseButtonTapped(_ sender: Any) {
        
        guard counterValue > 0 else {
            addHistoryEntry("Попытка уменьшить значение счётчика ниже 0")
            return
        }
        counterValue -= 1
        updateCounterLabel()
        addHistoryEntry("Значение изменено на -1")
    }
    
    @IBAction private func resetButtonTapped(_ sender: Any) {
        counterValue = 0
        updateCounterLabel()
        addHistoryEntry("Значение сброшено")
    }
    // MARK: - Private Methods
    private func addHistoryEntry(_ message:String) {
        let date = dateFormatter.string(from: Date())
        historyTextView.text += "\n[\(date)]\n\(message)"
    }
    private func updateCounterLabel() {
        counterLabel.text = "Значение счетчика: \(counterValue)"
    }
}
