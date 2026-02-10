//
//  WordCountViewModel.swift
//  MVVMPractice
//
//  Created by 전민돌 on 2/10/26.
//

import Foundation

final class WordCountViewModel {
    var inputText = Observable("")
    var outputCount = Observable(0)
    
    init() {
        print("WordCountViewModel init")
        
        inputText.bind { _ in
            print(">>> inputText.bind")
            self.countText()
        }
    }
    
    private func countText() {
        outputCount.value = inputText.value.count
    }
}
