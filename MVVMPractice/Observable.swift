//
//  Observable.swift
//  MVVMPractice
//
//  Created by 전민돌 on 2/10/26.
//

import Foundation

class Observable<T> {
    private var action: ((T) -> Void)?
    
    var value: T {
        didSet {
            print("Observable DidSet", value)
            action?(value)
        }
    }
    
    init(_ value: T) {
        print("Observable Init", value)
        self.value = value
    }
    
    func bind(action: @escaping (T) -> Void) {
        action(value)
        
        self.action = action
    }
}
