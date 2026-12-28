# blood-safari-extension

Blood v0.0.25 package providing the reusable core of a Safari content-blocker
and web-extension: rule compiler, C-ABI shims, Swift-binding schema,
verification model, and XcodeGen/Info.plist templates.

## Install

    blood pkg add github:chandrakumarreddy/blood-safari-extension@v0.1.1 --name blood_safari_extension
    blood pkg lock

## Layout

    src/safari_core/       rule model, compiler, matcher, verify model
    src/safari_capi/       C ABI shims + blood_swift schema
    templates/             Info.plist, manifest.json, entitlements, XcodeGen
    tests/                 Blood test specs

## What this package does

- Provides the rule model, compiler entry point, and reference matcher as
  Blood v0.0.25 modules with `caps: []` (no host access).
- Exports a stable C ABI for `blood-swift` to generate Swift 6 bindings.
- Ships a `verify.Model` implementation for rule-scoping invariants.
- Ships Safari lifecycle templates for the consuming Xcode project.

## What this package does not do

- Emit `.appex` bundles or `.xcodeproj` files.
- Perform signing or notarization.

## Build targets

    blood build --target macos-arm64    --emit staticlib
    blood build --target ios-arm64      --emit staticlib
    blood build --target ios-sim-arm64  --emit staticlib
    blood build --target visionos-arm64 --emit staticlib
    blood build --target wasm32-unknown-unknown --emit cdylib

## Status

v0.1.1 is a scaffold: ABI, types, and templates are stable; compiler and
matcher bodies are placeholders for the next version.

## License

MIT
