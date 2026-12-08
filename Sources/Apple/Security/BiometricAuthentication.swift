public import Foundation
public import LocalAuthentication

@preconcurrency
@MainActor
public enum BiometricAuthentication {
    public private(set) static var currentContext: LAContext?

    public static func discardContext() {
        currentContext = nil
    }

    nonisolated public static func nonInteractiveContext() -> LAContext {
        let context = LAContext()
        context.interactionNotAllowed = true
        return context
    }

    public static func canEvaluateBiometrics() -> Bool {
        canEvaluate(.deviceOwnerAuthenticationWithBiometrics, in: LAContext())
    }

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
