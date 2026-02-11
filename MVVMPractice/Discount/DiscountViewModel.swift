//
//  DiscountViewModel.swift
//  MVVMPractice
//
//  Created by 전민돌 on 2/10/26.
//

import UIKit

final class DiscountViewModel {
    var inputPriceText = Observable<String?>(nil)
    var inputPercentText = Observable<String?>(nil)
    var outputResultText = Observable("")
    var outputColor = Observable<UIColor>(.white)
    
    init() {
        inputPriceText.bind { _ in
            self.calculate()
        }
        
        inputPercentText.bind { _ in
            self.calculate()
        }
    }
    
    private func calculate() {
        guard let priceText = inputPriceText.value else {
            return
        }
        
        guard let percentText = inputPercentText.value else {
            return
        }
        
        // 1) 빈 값
        guard !priceText.isEmpty, !percentText.isEmpty else {
            self.outputResultText.value = "가격과 할인율을 입력해주세요"
            self.outputColor.value = .systemOrange
            
            return
        }
        
        // 2) 숫자 변환
        guard let price = Int(priceText),
              let percent = Int(percentText) else {
            self.outputResultText.value = "숫자만 입력해주세요"
            self.outputColor.value = .systemOrange
            
            return
        }
        
        // 3) 범위 체크
        guard price > 0 else {
            self.outputResultText.value = "가격은 0보다 커야 합니다"
            self.outputColor.value = .systemOrange
            
            return
        }
        
        guard percent >= 0, percent <= 100 else {
            self.outputResultText.value = "할인율은 0~100 사이로 입력해주세요"
            self.outputColor.value = .systemOrange
            
            return
        }
        
        // 4) 계산
        let discount = price * percent / 100
        let finalPrice = price - discount
        
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        
        let originalText = formatter.string(from: price as NSNumber)!
        let discountText = formatter.string(from: discount as NSNumber)!
        let finalText = formatter.string(from: finalPrice as NSNumber)!
        
        self.outputResultText.value = "₩\(originalText) → ₩\(discountText) 할인 → ₩\(finalText)"
        self.outputColor.value = .systemGreen
    }
}
