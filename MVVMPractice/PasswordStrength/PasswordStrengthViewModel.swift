//
//  PasswordStrengthViewModel.swift
//  MVVMPractice
//
//  Created by 전민돌 on 2/11/26.
//

import Foundation

final class PasswordStrengthViewModel {
    var inputPasswordText: Observable<String?> = Observable(nil)
    var outputStrengthText: Observable<String> = Observable("비밀번호를 입력해주세요")
    var outputLevelText: Observable<String> = Observable("0단계")
    
    init() {
        inputPasswordText.bind { _ in
            self.passwordChanged()
        }
    }
    
    private func passwordChanged() {
        guard let pw = inputPasswordText.value else {
            return
        }
        
        // 1) 빈 값
        guard !pw.isEmpty else {
            outputStrengthText.value = "비밀번호를 입력해주세요"
            outputLevelText.value = "0단계"
            
            return
        }
        
        // 2) 조건 체크
        var score = 0
        
        if pw.count >= 6 { score += 1 }   // 길이
        if pw.count >= 10 { score += 1 }   // 긴 길이
        
        let hasNumber = pw.contains(where: { $0.isNumber })
        if hasNumber { score += 1 }         // 숫자 포함
        
        let hasSpecial = pw.contains(where: { "!@#$%^&*".contains($0) })
        if hasSpecial { score += 1 }        // 특수문자 포함
        
        // 3) 단계별 판정
        switch score {
        case 0:
            outputStrengthText.value = "⚠️ 너무 짧습니다"
            outputLevelText.value = "0단계"
        case 1:
            outputStrengthText.value = "🔴 약함"
            outputLevelText.value = "1단계"
        case 2:
            outputStrengthText.value = "🟡 보통"
            outputLevelText.value = "2단계"
        case 3:
            outputStrengthText.value = "🟢 강함"
            outputLevelText.value = "3단계"
        default:
            outputStrengthText.value = "💪 매우 강함"
            outputLevelText.value = "3단계"
        }
    }
}
