//
//  CurrencyViewModel.swift
//  MVVMPractice
//
//  Created by 전민돌 on 2/10/26.
//

import Foundation

final class CurrencyViewModel {
    var inputAmountText = Observable<String?>("")
    var buttonTap = Observable(())
    var outputResult = Observable("")
    
    init() {
        print("CurrencyViewModel init")
        
        inputAmountText.bind {
            print(">>> inputAmountText.bind")
            self.convertAmount()
        }
    }
    
    private func convertAmount() {
        guard let amountText = inputAmountText.value,
              let amount = Double(amountText) else {
            
            outputResult.value = "올바른 금액을 입력해주세요"
            
            return
        }
        
        let exchangeRate = 1450.0
        let convertedAmount = amount / exchangeRate
        
        outputResult.value = String(format: "%.2f USD (약 $%.2f)", convertedAmount, convertedAmount)
    }
}
