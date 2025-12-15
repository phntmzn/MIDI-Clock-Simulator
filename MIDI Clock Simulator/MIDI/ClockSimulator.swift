import Foundation
import CoreMIDI

/// ClockSimulator
/// Simulates MIDI clock messages at a specified BPM
final class ClockSimulator {

    var bpm: Double
    private var timer: Timer?

    /// Callback triggered on each MIDI clock tick
    var tickCallback: (() -> Void)?

    /// Initialize with BPM
    init(bpm: Double = 120.0) {
        self.bpm = bpm
    }

    /// Start sending clock ticks
    func start() {
        stop() // Ensure no existing timer is running
        let interval = 60.0 / bpm / 24.0 // 24 MIDI clock ticks per quarter note
        timer = Timer.scheduledTimer(withTimeInterval: interval, repeats: true) { [weak self] _ in
            self?.tickCallback?()
        }
    }

    /// Stop sending clock ticks
    func stop() {
        timer?.invalidate()
        timer = nil
    }

    deinit {
        stop()
    }
}

// Example usage
let clock = ClockSimulator(bpm: 120)
clock.tickCallback = {
    print("Clock tick")
}
clock.start()
