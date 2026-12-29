import CoreMotion
import SwiftUI

/// Rolls a ball around a box using the phone's motion sensors.
final class TiltModel: ObservableObject {
    @Published var position: CGPoint = .zero
    @Published var available = true

    let radius: CGFloat = 22
    private var velocity: CGVector = .zero
    private var bounds: CGSize = .zero
    private let motion = CMMotionManager()

    func start(in size: CGSize) {
        bounds = size
        position = CGPoint(x: size.width / 2, y: size.height / 2)
        velocity = .zero
        available = motion.isDeviceMotionAvailable
        guard available, !motion.isDeviceMotionActive else { return }

        motion.deviceMotionUpdateInterval = 1.0 / 60.0
        motion.startDeviceMotionUpdates(to: .main) { [weak self] data, _ in
            guard let self, let gravity = data?.gravity else { return }
            self.step(gx: CGFloat(gravity.x), gy: CGFloat(gravity.y))
        }
    }

    func stop() {
        motion.stopDeviceMotionUpdates()
    }

    private func step(gx: CGFloat, gy: CGFloat) {
        let friction: CGFloat = 0.985
        let bounce: CGFloat = -0.6

        // Screen y points down, sensor y points up.
        velocity.dx = (velocity.dx + gx * 0.6) * friction
        velocity.dy = (velocity.dy - gy * 0.6) * friction

        var next = CGPoint(x: position.x + velocity.dx, y: position.y + velocity.dy)
        let maxX = max(radius, bounds.width - radius)
        let maxY = max(radius, bounds.height - radius)

        if next.x < radius { next.x = radius; velocity.dx *= bounce }
        if next.x > maxX { next.x = maxX; velocity.dx *= bounce }
        if next.y < radius { next.y = radius; velocity.dy *= bounce }
        if next.y > maxY { next.y = maxY; velocity.dy *= bounce }

        position = next
    }
}
