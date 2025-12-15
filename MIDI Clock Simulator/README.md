

# MIDI Clock Simulator

A Swift-based application that simulates MIDI clock messages in real time. Ideal for testing sequencers, synchronization, and tempo-based MIDI effects.

---

## Features

- Generate MIDI clock ticks at configurable BPM
- Visualize clock ticks and current tick count
- Start and stop clock simulation with SwiftUI interface
- Modular architecture separating clock engine, utilities, and UI

---

## Project Structure

```
MIDIClockSim/
├── MIDI/
│   └── ClockSimulator.swift      # Simulates MIDI clock messages
├── Utilities/
│   └── TimerUtilities.swift      # Helper functions for scheduling tasks
└── Views/
    └── ClockView.swift           # SwiftUI view displaying clock ticks
```

---

## How It Works

1. **ClockSimulator** calculates tick intervals based on BPM and sends ticks at 24 per quarter note.
2. **TimerUtilities** assists with repeated scheduling tasks.
3. **ClockView** displays the current tick count and provides controls to start/stop the clock.

```
ClockSimulator → TimerUtilities → ClockView
```

---

## Example Usage

### Start Clock
```swift
let clock = ClockSimulator(bpm: 120)
clock.tickCallback = {
    print("Clock tick")
}
clock.start()
```

### Stop Clock
```swift
clock.stop()
```

### SwiftUI View
```swift
ClockView() // Displays tick count and control buttons
```

---

## Roadmap

- Output real MIDI Clock messages to external devices
- Dynamic BPM changes and swing support
- Visual metronome grid or timeline
- Integration with sequencers and MIDI tools

---

## License

MIT License

Simulate and visualize MIDI clock messages in real time using Swift and SwiftUI.