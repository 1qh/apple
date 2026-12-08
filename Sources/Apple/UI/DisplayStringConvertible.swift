/// A value with 1 user-facing rendering.
public protocol DisplayStringConvertible {
    /// The text shown for this value.
    var displayString: DisplayString { get }
}
