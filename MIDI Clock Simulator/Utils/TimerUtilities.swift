import Foundation

/// TimerUtilities
/// Helper functions for scheduling repeated tasks
final class TimerUtilities {

    /// Schedule a repeating task with a specified interval
    /// - Parameters:
    ///   - interval: Time interval in seconds
    ///   - block: Closure to execute on each tick
    /// - Returns: A Timer instance
    static func scheduleRepeating(interval: TimeInterval, block: @escaping () -> Void) -> Timer {
        let timer = Timer.scheduledTimer(withTimeInterval: interval, repeats: true) { _ in
            block()
        }
        return timer
    }
}
