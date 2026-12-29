import SwiftUI
import UIKit

struct ContentView: View {
    @AppStorage("taps") private var taps = 0
    @StateObject private var tilt = TiltModel()

    var body: some View {
        VStack(spacing: 24) {
            VStack(spacing: 6) {
                Text("It works!")
                    .font(.largeTitle.bold())
                Text("Built from Windows, running on iOS \(UIDevice.current.systemVersion)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
            }

            tiltBox

            VStack(spacing: 12) {
                Button {
                    taps += 1
                    UIImpactFeedbackGenerator(style: .medium).impactOccurred()
                } label: {
                    Text("Tapped \(taps) times")
                        .font(.title3.bold())
                        .monospacedDigit()
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 10)
                }
                .buttonStyle(.borderedProminent)
                .tint(.orange)

                Text("Close the app and reopen it. The count should still be here.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)

                Button("Reset count") { taps = 0 }
                    .font(.footnote)
                    .disabled(taps == 0)
            }
        }
        .padding(24)
    }

    private var tiltBox: some View {
        GeometryReader { geo in
            ZStack {
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color(white: 0.12))

                Text(tilt.available ? "Tilt your phone" : "No motion sensor found")
                    .foregroundStyle(.secondary)

                Circle()
                    .fill(Color.orange)
                    .frame(width: tilt.radius * 2, height: tilt.radius * 2)
                    .position(tilt.position)
            }
            .onAppear { tilt.start(in: geo.size) }
            .onDisappear { tilt.stop() }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Ball that rolls when you tilt the phone")
    }
}
