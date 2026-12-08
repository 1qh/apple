/// Cancellation-aware waits for UI timing.
public enum AsyncDelay {
    /// Pause after the last keystroke before a search-as-you-type query runs.
    public static let typeaheadDebounce = Duration.milliseconds(300)

    /// Sleeps for `duration`; tells whether the wait ran to its end.
    ///
    /// - Parameter duration: How long to wait.
    /// - Returns: `true` when the task was never cancelled; `false` when cancellation cut the wait short.
    public static func completeUnlessCancelled(for duration: Duration) async -> Bool {
        do {
            try await Task.sleep(for: duration)
            return !Task.isCancelled
        } catch {
            return false
        }
    }
}
