# Tools

Product-neutral command line helpers for iOS app repositories. The daily command is `apple`.

The public contract is the `apple` command. It is optimized for coding agents:
commands are deterministic, failures name the missing tool or contract, and one
CLI-owned command catalog drives help plus JSON discovery. Current gate
runner internals use Python only as local developer tooling, and the substrate
gates compile and lint those scripts before consumer repos inherit them.
Consumer app runtimes stay Swift/native and do not depend on Python.
`apple doctor --fast` fails when a fast-loop helper, strict config file, or
external gate binary is missing. `apple doctor --all` also checks dedicated
on-demand dead-code tooling.

## Install

Install the single command into PATH for agent-operated sessions:

```sh
tools/install-local
apple doctor
apple doctor --fast
```

Successful install prints `ok`. Why: agent sessions need a terse,
machine-checkable success contract before they depend on `apple`.

Consumer repos should depend on `apple`, not a checkout-relative tool path.

## Agent contract

Future coding-agent sessions should learn and use one command:

```sh
apple commands --json
apple doctor --fast --json
apple doctor --all --json
apple version --json
apple path --json swiftlint-config
apple path --json markdownlint-config
apple path --json typos-config
apple lint run-all --selftest
apple lint dead-code --help
apple lint markdown tools/README.md
apple lint typos --hidden
apple lint checkmake Makefile
apple lint shellcheck tools/*.sh
apple lint shfmt tools/*.sh
apple lint editorconfig
apple lint yamllint .github/workflows/*.yml
apple lint taplo Package.swift
apple lint taplo-format Package.swift
apple lint lychee README.md
apple fmt shfmt tools/*.sh
apple fmt taplo Package.swift
apple lint swiftformat --version
```

Do not call substrate helper files directly from consumer repos. If a generic
operation is missing from `apple`, add it to `apple` first, dogfood it here, then
consume the command from app repositories.

## `apple lint run-all`

Runs the fast generic quality gates for this package. This is the public command
form for agents; `tools/lint/run-all` is the implementation behind it:

- `apple doctor --fast` public fast-loop contract verification.
- Swift package tests.
- `apple lint shellcheck` and `apple lint shfmt` for shell scripts.
- SwiftLint strict, SwiftFormat lint, and shared launch-config access checks for Swift roots.
- false-green shell verification checks for scripts and Makefiles.
- Python syntax/Ruff checks, `apple lint editorconfig`, `apple lint typos`,
  `apple lint yamllint`, `apple lint taplo`, `apple lint taplo-format`, JSON,
  `apple lint markdown`, `apple lint checkmake`, and `apple lint lychee` offline
  markdown link checks.
- product-neutrality scan for terms that belong in consumer apps.

Selectors are available for fast local iteration:

```sh
apple lint run-all --list-gates
apple lint run-all --only swiftlint
apple lint run-all --from editorconfig
apple lint run-all --after swiftformat
```

Final proof uses `apple lint run-all` without selectors.

Full tooling proof also runs `apple doctor --all`; it is separate from the fast
gate because dead-code scanning remains dedicated and on-demand.

## `apple lint dead-code`

Runs the dedicated dead-code gate with Periphery. This is explicit and on-demand, not part of fast `run-all`.

```sh
apple lint dead-code --help
apple lint dead-code
```

## `apple lint swiftformat`

Runs SwiftFormat with the substrate strict config. Consumers should call this
through `apple` so formatting policy stays substrate-owned.

```sh
apple lint swiftformat --lint Sources Tests
```

## `apple lint markdown`

Runs Markdownlint with the substrate strict config. Consumers should use this
public command instead of passing `apple path markdownlint-config` to
`markdownlint-cli2` themselves.

```sh
apple lint markdown README.md docs/**/*.md
```

## `apple lint typos`

Runs Typos with the substrate dictionary. Consumers should use this public
command instead of manually passing `apple path typos-config` to `typos`.
Repository internals such as `.git`, `.build`, and `.swiftpm` are excluded by
the command.

```sh
apple lint typos --hidden
```

## `apple lint checkmake`

Runs Checkmake with the substrate strict config. Consumers should use this
public command instead of copying `.checkmake.ini`.

```sh
apple lint checkmake Makefile tools/make/*.mk
```

## `apple lint shellcheck`

Runs ShellCheck with substrate strict flags (`-x -S style`). Consumers should
use this public command instead of hand-picking flags.

```sh
apple lint shellcheck tools/**/*.sh
```

## `apple lint shfmt`

Runs diff-only shfmt with substrate strict flags (`-d -i 2 -ci -bn`).
Consumers should use this public lint command for verification loops.

```sh
apple lint shfmt tools/**/*.sh
```

## `apple lint editorconfig`

Runs EditorConfig Checker with the substrate strict config by default. Consumers
that have legitimate product-generated-file exclusions may pass their own
checker config explicitly while still using the same public command.

```sh
apple lint editorconfig
apple lint editorconfig -config .editorconfig-checker.json
```

## `apple lint yamllint`

Runs Yamllint in strict mode with the substrate strict config by default. Product
repos may pass a product-owned config when local YAML overlays are required.

```sh
apple lint yamllint .github/workflows/*.yml
apple lint yamllint -c .yamllint.yml .
```

## `apple lint taplo`

Runs Taplo TOML lint with stable non-color output.

```sh
apple lint taplo Package.swift ./**/*.toml
```

## `apple lint taplo-format`

Runs Taplo TOML format checking without modifying files.

```sh
apple lint taplo-format Package.swift ./**/*.toml
```

## `apple lint lychee`

Runs Lychee with offline, no-progress output for deterministic documentation
link checks.

```sh
apple lint lychee README.md docs/**/*.md
```

## `apple fmt shfmt`

Formats shell scripts with the same substrate strict flags that `apple lint shfmt`
uses for diff-only verification.

```sh
apple fmt shfmt tools/**/*.sh
```

## `apple fmt taplo`

Formats TOML files with Taplo.

```sh
apple fmt taplo Package.swift ./**/*.toml
```

## `apple lint swift-gates`

Runs the reusable Swift lint bundle: SwiftLint strict, SwiftFormat lint, and
`no-direct-bundle-config` over the same roots. Consumers may pass a local
SwiftLint overlay when product rules are required. The overlay contains
product-only rules; `apple` composes it over the substrate strict floor at
runtime. Consumers should use the substrate SwiftFormat config unless a
product-only formatting rule is required.

```sh
apple lint swift-gates Sources Tests
apple lint swift-gates --swiftlint-overlay .swiftlint.yml App
```

## `apple lint false-green`

Fails scripts that read `$?` after a pipeline without `set -o pipefail` or
`PIPESTATUS`. This keeps build, lint, and release verification from passing on
formatter/log-tail exit codes.

```sh
apple lint false-green tools Makefile
apple lint false-green --selftest
```

## `apple lint no-direct-apple-helper`

Fails consumer Makefiles that reimplement product-neutral iOS helper snippets
already owned by this substrate: simulator create/boot/list/install/launch/reset/push,
simulator privacy/location/UI/log/app-container helpers, ad-hoc simulator app
signing, physical-device install/launch/discovery/app inspection, LAN URL
discovery, and generic ExportOptions plist writing.

```sh
apple lint no-direct-apple-helper Makefile scripts
apple lint no-direct-apple-helper --selftest
```

## `apple lint substrate-adoption`

Fails consumer Swift roots that copy substrate-owned primitives instead of
importing `Apple`. The gate currently blocks local `FlowLayout`,
`PressScaleButtonStyle`, `ShimmerView`, `Base64URL`, and internet date-time
codec copies, plus direct UIKit haptic generators and direct LocalAuthentication
context construction or policy evaluation. Scope it to current app roots; do not point it at this
substrate package itself.

```sh
apple lint substrate-adoption App Sources
apple lint substrate-adoption --selftest
```

## `apple lint no-direct-bundle-config`

Fails direct Swift `Bundle.main` Info.plist reads. Consumers should expose an
app-local config facade backed by `InfoDictionaryConfig` instead, so placeholder
and empty-value semantics stay shared.

```sh
apple lint no-direct-bundle-config Sources
apple lint no-direct-bundle-config --selftest
```

## `apple device`

Owns local device, simulator, LAN URL, and signing identity discovery.

Consumers provide project-specific values through arguments or environment variables. The script never stores app names, bundle identifiers, tester lists, or backend hosts.

```sh
apple device simulator-udid --name "iPhone 17 Pro Max"
apple device physical-device-udid
apple device list-devices --json-output /tmp/devices.json
apple device app-info --device <core-device-udid> --bundle-id dev.example.app --json-output /tmp/apps.json
apple device install-launch --app /tmp/App.app --bundle-id dev.example.app
apple device team-id --team-name "Developer Name"
apple device lan-url --port 5174
```

## `apple sim`

Owns product-neutral simulator operations that otherwise tend to be copied into
every app Makefile.

```sh
apple sim create-if-needed --name "iPhone 17 Pro Max" --device-type com.apple.CoreSimulator.SimDeviceType.iPhone-17-Pro-Max
apple sim boot-wait --name "iPhone 17 Pro Max" --open
apple sim booted-udid --name "iPhone 17 Pro Max"
apple sim list-devices --booted
apple sim install --app /tmp/App.app --codesign retry
apple sim install-launch --app /tmp/App.app --bundle-id dev.example.app --codesign retry
apple sim launch --bundle-id dev.example.app --env DEBUG_CAPTURE=1
apple sim terminate --bundle-id dev.example.app
apple sim uninstall --bundle-id dev.example.app
apple sim privacy --service camera --bundle-id dev.example.app
apple sim location --latlng 21.0285,105.8542
apple sim ui --appearance dark
apple sim log-show --predicate 'subsystem == "dev.example.app"' --last 60s --info
apple sim log-stream --predicate 'subsystem == "dev.example.app"' --level info
apple sim app-container --bundle-id dev.example.app --type app
apple sim shutdown --device "iPhone 17 Pro Max"
apple sim keychain-reset
apple sim push --bundle-id dev.example.app --payload fixtures/push.apns
apple sim nuke-all
```

## `apple xcode`

Owns generic Xcode helper artifacts that should not be handwritten inside
consumer Makefiles.

```sh
apple xcode export-options \
  --team-id ABCDE12345 \
  --output /tmp/ExportOptions.plist \
  --signing-style automatic \
  --signing-certificate "Apple Distribution"
```

## `apple path`

Prints installed substrate paths for tools that require a file path. The target
list is CLI-owned by the command catalog, and smoke tests verify help text, JSON
discovery, successful path responses, and JSON failure responses stay consistent.

```sh
apple path root
apple path checkmake-config
apple path editorconfig-checker-config
apple path markdownlint-config
apple path ruff-config
apple path swiftlint-config
apple path swiftformat-config
apple path typos-config
apple path yamllint-config
```
