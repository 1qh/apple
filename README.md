# Apple substrate

Reusable SwiftUI app substrate. Docs live in the sibling
`../apple-doc` repository.

## Current baseline

- Swift package floor: iOS and iPadOS 27, macOS 27: the newest releases only.
- Code primitives: app identity, Info.plist config parsing, backend origin
  validation, release channel config, telemetry keys/environment/trace defaults, cancellable async interaction delays,
  skeleton-loading shimmer UI, press-scale button feedback, wrapping flow layout, haptic feedback intents, ISO-8601 internet date codec, base64url codec,
  biometric authentication/non-interactive contexts, and debug backend override storage.
- Tooling primitives: strict SwiftFormat, SwiftLint, launch-config access,
  substrate-adoption, false-green verification, Python tooling lint,
  editorconfig, markdown, YAML, JSON, shell, typo, CLI doctor, package-test,
  and product-neutrality gates.
- CLI config discovery: `apple path` exposes every strict config used by public
  gates, including the repository typo dictionary. `apple doctor --fast` proves
  fast-loop helpers and gates; `apple doctor --all` also proves dedicated
  on-demand dead-code tooling.
- Runtime boundary: substrate ships Swift app primitives and local development
  tools only. Python is used only to implement and dogfood local gate scripts;
  no consumer app runtime depends on Python.

## Gates

```sh
apple lint run-all
apple lint run-all --list-gates
apple lint run-all --from swiftlint
apple lint substrate-adoption App
apple lint dead-code
```

`apple lint run-all` is the fast development gate. `apple lint substrate-adoption` is the
consumer-app guard against copied substrate-owned primitives. `apple lint dead-code` is explicit because
dead-code scans can be slower and should not block every small edit loop.
