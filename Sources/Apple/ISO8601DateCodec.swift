public import Foundation

/// RFC 3339 internet date-times, with or without fractional seconds.
public enum ISO8601DateCodec {
    /// Parses a date-time; `nil` for a date alone or malformed text.
    public static func parseInternetDateTime(_ value: String) -> Date? {
        date(from: value, options: [.withInternetDateTime, .withFractionalSeconds])
            ?? date(from: value, options: [.withInternetDateTime])
    }

    /// Formats a date-time in UTC with fractional seconds.
    public static func string(from date: Date) -> String {
        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        return formatter.string(from: date)
    }

    private static func date(from value: String, options: ISO8601DateFormatter.Options) -> Date? {
        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = options
        return formatter.date(from: value)
    }
}
