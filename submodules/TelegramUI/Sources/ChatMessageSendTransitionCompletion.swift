import Foundation

/// Send animations temporarily own the real bubble, not a disposable snapshot. Always return it
/// to the row, even if Core Animation drops its stop callback or the layer leaves the render tree.
/// Main-queue only, like the send transition itself.
final class ChatMessageSendTransitionCompletion {
    typealias Schedule = (TimeInterval, @escaping () -> Void) -> Void

    private(set) var isCompleted = false
    private var completion: (() -> Void)?

    init(duration: TimeInterval,
         schedule: Schedule = { delay, work in
             DispatchQueue.main.asyncAfter(deadline: .now() + delay, execute: work)
         },
         completion: @escaping () -> Void) {
        self.completion = completion
        schedule(max(0.0, duration) + 0.1) { [weak self] in
            self?.complete()
        }
    }

    func complete() {
        guard !self.isCompleted else {
            return
        }
        self.isCompleted = true
        let completion = self.completion
        self.completion = nil
        completion?()
    }
}
