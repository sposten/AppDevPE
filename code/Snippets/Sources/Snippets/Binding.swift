import SwiftUI

struct VolumeScreen: View {
    @State private var volume = 0.5

    var body: some View {
        VolumeSlider(volume: $volume)
        Text(volume, format: .percent.precision(.fractionLength(0)))
    }
}

struct VolumeSlider: View {
    @Binding var volume: Double

    var body: some View {
        Slider(value: $volume) { Text("Volume") }
    }
}
