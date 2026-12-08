public import SwiftUI

public struct PressScaleButtonStyle: ButtonStyle {
    private struct PressScaleBody: View {
        @Environment(\.accessibilityReduceMotion)
        private var reduceMotion

        let configuration: Configuration
        let scale: CGFloat

        var body: some View {
            configuration.label
                .scaleEffect(configuration.isPressed ? scale : 1)
                .animation(
                    reduceMotion ? nil : .spring(duration: 0.25, bounce: 0.35),
                    value: configuration.isPressed,
                )
        }
    }

    private let scale: CGFloat

    public init(scale: CGFloat = 0.97) {
        self.scale = scale
    }

    public func makeBody(configuration: Configuration) -> some View {
        PressScaleBody(configuration: configuration, scale: scale)
    }
}

extension ButtonStyle where Self == PressScaleButtonStyle {
    /// A button style that shrinks while pressed, without motion under Reduce Motion.
    public static var pressScale: PressScaleButtonStyle {
        PressScaleButtonStyle()
    }
}
