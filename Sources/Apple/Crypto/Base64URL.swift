public import Foundation

/// Base64url (RFC 4648 section 5) without padding, as JWTs and WebAuthn use.
public enum Base64URL {
    /// Decodes base64url, padded or not, around whitespace; `nil` for empty or malformed text.
    public static func decode(_ value: String) -> Data? {
        let normalized = value.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !normalized.isEmpty else {
            return nil
        }

        var buffer = normalized
            .replacing("-", with: "+")
            .replacing("_", with: "/")
        let remainder = buffer.count % 4
        if remainder == 1 {
            return nil
        }
        if remainder > 0 {
            buffer.append(String(repeating: "=", count: 4 - remainder))
        }
        return Data(base64Encoded: buffer)
    }

    /// Encodes bytes as unpadded base64url.
    public static func encode(_ data: Data) -> String {
        data.base64EncodedString()
            .replacing("+", with: "-")
            .replacing("/", with: "_")
            .replacing("=", with: "")
    }
}
