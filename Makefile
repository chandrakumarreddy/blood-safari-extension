.PHONY: check test build clean

check:
	blood check

test:
	blood test

build:
	blood build --target macos-arm64    --emit staticlib
	blood build --target ios-arm64      --emit staticlib
	blood build --target ios-sim-arm64  --emit staticlib
	blood build --target visionos-arm64 --emit staticlib
	blood build --target wasm32-unknown-unknown --emit cdylib

clean:
	rm -rf target build
