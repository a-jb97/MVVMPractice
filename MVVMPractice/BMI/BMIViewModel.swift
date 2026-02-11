//
//  BMIViewModel.swift
//  MVVMPractice
//
//  Created by 전민돌 on 2/11/26.
//

import UIKit

class BMIViewModel {
    var inputHeightText: Observable<String?> = Observable(nil)
    var inputWeightText: Observable<String?> = Observable(nil)
    var outputText: Observable<String> = Observable("")
    var outputColor: Observable<UIColor> = Observable(.white)
    
    init() {
        inputHeightText.bind { _ in
            self.calculate()
        }
        
        inputWeightText.bind { _ in
            self.calculate()
        }
    }
    
    private func calculate() {
        guard let heightText = inputHeightText.value,
              let weightText = inputWeightText.value else {
            return
        }
        
        // 1) 빈 값
        guard !heightText.isEmpty, !weightText.isEmpty else {
            outputText.value = "키와 몸무게를 입력해주세요"
            outputColor.value = .red.withAlphaComponent(0.3)
            
            return
        }
        
        // 2) 숫자 변환
        guard let height = Double(heightText),
              let weight = Double(weightText) else {
            outputText.value = "숫자만 입력해주세요"
            outputColor.value = .red.withAlphaComponent(0.3)
            
            return
        }
        
        // 3) 유효 범위
        guard height > 0, weight > 0 else {
            outputText.value = "0보다 큰 값을 입력해주세요"
            outputColor.value = .red.withAlphaComponent(0.3)
            
            return
        }
        
        // 4) BMI 계산
        let heightInMeter = height / 100
        let bmi = weight / (heightInMeter * heightInMeter)
        let bmiText = String(format: "%.1f", bmi)
        
        switch bmi {
        case ..<18.5:
            outputText.value = "BMI: \(bmiText) (저체중)"
            outputColor.value = .yellow.withAlphaComponent(0.3)
        case 18.5..<25:
            outputText.value = "BMI: \(bmiText) (정상) ✅"
            outputColor.value = .green.withAlphaComponent(0.3)
        case 25..<30:
            outputText.value = "BMI: \(bmiText) (과체중)"
            outputColor.value = .yellow.withAlphaComponent(0.3)
        default:
            outputText.value = "BMI: \(bmiText) (비만)"
            outputColor.value = .yellow.withAlphaComponent(0.3)
        }
    }
}
