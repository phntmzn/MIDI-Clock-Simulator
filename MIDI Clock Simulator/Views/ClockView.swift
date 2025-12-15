

import SwiftUI

struct ClockView: View {

    @State private var tickCount: Int = 0
    private let clock = ClockSimulator(bpm: 120)

    var body: some View {
        VStack(spacing: 20) {
            Text("MIDI Clock Simulator")
                .font(.largeTitle)
                .bold()
                .padding()

            Text("Tick Count: \(tickCount)")
                .font(.title2)
                .padding()
                .background(Color.blue.opacity(0.2))
                .cornerRadius(8)

            HStack(spacing: 20) {
                Button("Start") {
                    clock.tickCallback = {
                        DispatchQueue.main.async {
                            tickCount += 1
                        }
                    }
                    clock.start()
                }
                .padding()
                .background(Color.green)
                .foregroundColor(.white)
                .cornerRadius(8)

                Button("Stop") {
                    clock.stop()
                }
                .padding()
                .background(Color.red)
                .foregroundColor(.white)
                .cornerRadius(8)
            }

            Spacer()
        }
        .padding()
    }
}

struct ClockView_Previews: PreviewProvider {
    static var previews: some View {
        ClockView()
    }
}