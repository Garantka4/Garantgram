import Foundation

// Standalone host regression tests. Compiles the same completion owner used by the app without
// UIKit, so dropped callbacks can be tested deterministically before the full IPA build.
@main
enum ChatMessageSendTransitionCompletionTests {
    static func main() {
        var scheduled: [(TimeInterval, () -> Void)] = []
        var restores = 0
        let dropped = ChatMessageSendTransitionCompletion(
            duration: 0.3,
            schedule: { scheduled.append(($0, $1)) },
            completion: { restores += 1 }
        )
        precondition(restores == 0 && !dropped.isCompleted)
        precondition(abs(scheduled[0].0 - 0.4) < 0.000001)
        scheduled.removeFirst().1()
        precondition(restores == 1 && dropped.isCompleted, "Missing CA callback stranded the bubble")
        dropped.complete()
        precondition(restores == 1, "Late CA callback restored content twice")

        let normal = ChatMessageSendTransitionCompletion(
            duration: 0.5,
            schedule: { scheduled.append(($0, $1)) },
            completion: { restores += 1 }
        )
        normal.complete()
        precondition(restores == 2)
        scheduled.removeFirst().1()
        precondition(restores == 2, "Deadline repeated a delivered CA completion")

        var reentrant: ChatMessageSendTransitionCompletion!
        reentrant = ChatMessageSendTransitionCompletion(
            duration: 0.0,
            schedule: { scheduled.append(($0, $1)) },
            completion: {
                restores += 1
                reentrant.complete()
            }
        )
        reentrant.complete()
        scheduled.removeFirst().1()
        precondition(restores == 3, "Reentrant teardown was not idempotent")

        let cancelled = ChatMessageSendTransitionCompletion(
            duration: 0.5,
            schedule: { scheduled.append(($0, $1)) },
            completion: { restores += 1 }
        )
        cancelled.complete()
        let replacement = ChatMessageSendTransitionCompletion(
            duration: 0.5,
            schedule: { scheduled.append(($0, $1)) },
            completion: { restores += 1 }
        )
        scheduled.removeFirst().1()
        cancelled.complete()
        precondition(!replacement.isCompleted && restores == 4,
                     "Old callback completed the replacement transition")
        scheduled.removeFirst().1()
        precondition(replacement.isCompleted && restores == 5)

        weak var released: ChatMessageSendTransitionCompletion?
        do {
            let temporary = ChatMessageSendTransitionCompletion(
                duration: 3.0,
                schedule: { scheduled.append(($0, $1)) },
                completion: { restores += 1 }
            )
            released = temporary
        }
        precondition(released == nil, "Deadline retained a completed screen")
        scheduled.removeFirst().1()
        precondition(restores == 5)
        print("Send transition completion: all regression checks passed")
    }
}
