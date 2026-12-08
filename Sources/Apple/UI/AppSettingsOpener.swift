#if canImport(UIKit)
public import UIKit
#endif

/// Product-neutral helper for opening the current app's Settings page.
///
/// Product apps own the surrounding copy and permission policy. Substrate owns
/// the easy-to-drift `UIApplication.openSettingsURLString` construction and
/// delegates the UIKit handoff to `ExternalURLOpener`.
public enum AppSettingsOpener {
    #if canImport(UIKit)
    /// The URL of this app's page in Settings.
    public static var settingsURL: URL? {
        URL(string: UIApplication.openSettingsURLString)
    }

    /// Opens this app's page in Settings; `completion` gets whether it opened.
    @preconcurrency
    @MainActor
    public static func open(completion: ((Bool) -> Void)? = nil) {
        guard let url = settingsURL else {
            completion?(false)
            return
        }

        ExternalURLOpener.open(url, completion: completion)
    }
    #endif
}
