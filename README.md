# blood-safari-extension

Blood v0.0.25 package providing the reusable core of a Safari content-blocker
and web-extension: rule compiler, C-ABI shims, Swift-binding schema,
verification model, and XcodeGen/Info.plist templates.

## Install

    blood pkg add github:chandrakumarreddy/blood-safari-extension@v0.1.1 \
      --name blood_safari_extension --allow-ffi \
      --allow-callback safari_compile_rules \
      --allow-callback safari_match_request \
      --allow-callback safari_verify_rules \
      --allow-callback safari_version
    blood pkg lock

## Layout

    src/safari_core/       rule model, compiler, matcher, verify model
    src/safari_capi/       C ABI shims + blood_swift schema
    templates/             Info.plist, manifest.json, entitlements, XcodeGen
    tests/                 Blood test specs

## What this package does

- Provides the rule model, compiler entry point, and reference matcher as
  Blood v0.0.25 modules with `caps: []` (no host access).
- Exports a C ABI in the `blood-swift` wire convention, with a matching
  `schema.binding`, to generate Swift 6 bindings.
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

The wasm target needs `wasm-ld` (`brew install lld`).

## Status

v0.1.1 is a scaffold. `safari_compile_rules` and `safari_verify_rules` return
error 3 (`not_implemented`), and `safari_match_request` always returns
`ACTION_IGNORE`.

v0.1.0 cannot be installed as a dependency. v0.1.1 renames the package and its
namespaces to `blood_safari_extension`, adds the `written` and `err` parameters
to the fallible C functions, and removes `safari_last_error`.

## License

MIT
