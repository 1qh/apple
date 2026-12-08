#if canImport(UIKit)
public import UIKit
#endif

/// Product-neutral haptic intent helpers.
///
/// Product apps own preference gating, analytics, ledgering, and copy. Substrate
/// owns the small, easy-to-drift UIKit generator mapping for common intents.
public enum HapticFeedback {
    /// Light impact: a small UI element settling, such as a toggle. No-op without UIKit.
    public static func light() {
        #if canImport(UIKit)
        impact(.light)
        #endif
    }

    /// Medium impact: a card or sheet snapping into place. No-op without UIKit.
    public static func medium() {
        #if canImport(UIKit)
        impact(.medium)
        #endif
    }

    /// Heavy impact: a large or forceful UI change. No-op without UIKit.
    public static func heavy() {
        #if canImport(UIKit)
        impact(.heavy)
        #endif
    }

    /// Success notification: a task finished as asked. No-op without UIKit.
    public static func success() {
        #if canImport(UIKit)
        notification(.success)
        #endif
    }

    /// Warning notification: a task needs the person's attention. No-op without UIKit.
    public static func warning() {
        #if canImport(UIKit)
        notification(.warning)
        #endif
    }

    /// Error notification: a task failed. No-op without UIKit.
    public static func error() {
        #if canImport(UIKit)
        notification(.error)
        #endif
    }

    /// Selection change: a picker or segmented value moved. No-op without UIKit.
    public static func selection() {
        #if canImport(UIKit)
        UISelectionFeedbackGenerator().selectionChanged()
        #endif
    }

    #if canImport(UIKit)
    private static func impact(_ style: UIImpactFeedbackGenerator.FeedbackStyle) {
        UIImpactFeedbackGenerator(style: style).impactOccurred()
    }

    private static func notification(_ type: UINotificationFeedbackGenerator.FeedbackType) {
        UINotificationFeedbackGenerator().notificationOccurred(type)
    }
    #endif
}
