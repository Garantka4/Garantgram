import Foundation
import UIKit
import SwiftSignalKit

public typealias ListViewTransaction = (@escaping () -> Void) -> Void

public final class ListViewTransactionQueue {
    private var transactions: [ListViewTransaction] = []
    public final var transactionCompleted: () -> Void = { }
    
    public init() {
    }
    
    public func addTransaction(_ transaction: @escaping ListViewTransaction) {
        precondition(Thread.isMainThread)
        let beginTransaction = self.transactions.isEmpty
        self.transactions.append(transaction)
        
        if beginTransaction {
            self.runCurrentTransaction()
        }
    }
    
    private func runCurrentTransaction() {
        guard let currentTransaction = self.transactions.first else {
            return
        }
        
        var isCompleted = false
        let onComplete: () -> Void = { [weak self] in
            precondition(Thread.isMainThread)
            guard !isCompleted else {
                return
            }
            isCompleted = true
            
            self?.endTransaction()
        }
        
        currentTransaction(onComplete)
    }
    
    private func endTransaction() {
        precondition(Thread.isMainThread)
        self.transactionCompleted()
        self.transactions.removeFirst()
        if !self.transactions.isEmpty {
            // Queue.async runs inline on main. Yield between queued transactions
            // so synchronous layout callbacks cannot recursively drain the list.
            Queue.mainQueue().justDispatch { [weak self] in
                self?.runCurrentTransaction()
            }
        }
    }
}
