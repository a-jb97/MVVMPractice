//
//  Observable.swift
//  MVVMPractice
//
//  Created by 전민돌 on 2/10/26.
//

import Foundation

class Observable<T> {
    private var action: (() -> Void)?
    
    var value: T {
        didSet {
            print("Observable DidSet", value)
            action?()
        }
    }
    
    init(_ value: T) {
        print("Observable Init", value)
        self.value = value
    }
    
    func bind(action: @escaping () -> Void) {
        action()
        
        self.action = action
    }
}
