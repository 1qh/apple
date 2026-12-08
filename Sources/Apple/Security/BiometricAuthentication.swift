public import Foundation
public import LocalAuthentication

/// Face ID and Touch ID through LocalAuthentication.
@preconcurrency
@MainActor
public enum BiometricAuthentication {
    /// The context of the evaluation in flight, if any.
    public private(set) static var currentContext: LAContext?

    /// Invalidates and drops the current context.
    public static func discardContext() {
        currentContext = nil
    }

    /// A context that never prompts, for checks that must stay silent.
    nonisolated public static func nonInteractiveContext() -> LAContext {
        let context = LAContext()
        context.interactionNotAllowed = true
        return context
    }

    /// Tells whether biometrics are enrolled and allowed on this device.
    public static func canEvaluateBiometrics() -> Bool {
        canEvaluate(.deviceOwnerAuthenticationWithBiometrics, in: LAContext())
    }

    /// Prompts with `reason` (biometrics, or the passcode when allowed); the passed context becomes `currentContext`, `nil` on
    /// refusal.
    public static func authenticate(
        reason: String,
        allowableReuseDuration: TimeInterval = 10,
        fallbackToDeviceOwnerAuthentication: Bool = false,
    ) async -> LAContext? {
        let context = LAContext()
        context.touchIDAuthenticationAllowableReuseDuration = allowableReuseDuration
        let policy: LAPolicy
        if canEvaluate(.deviceOwnerAuthenticationWithBiometrics, in: context) {
            policy = .deviceOwnerAuthenticationWithBiometrics
        } else if fallbackToDeviceOwnerAuthentication {
            guard canEvaluate(.deviceOwnerAuthentication, in: context) else {
                return nil
            }

            policy = .deviceOwnerAuthentication
        } else {
            return nil
        }

        do {
            let ok = try await context.evaluatePolicy(policy, localizedReason: reason)
            guard ok else {
                return nil
            }

            currentContext = context
            return context
        } catch {
            return nil
        }
    }

    /// The SDK offers this check only with an Objective-C error out-pointer, so this is its 1 `unsafe` call site.
    private static func canEvaluate(_ policy: LAPolicy, in context: LAContext) -> Bool {
        var error: NSError?
        return unsafe context.canEvaluatePolicy(policy, error: &error)
    }
}
