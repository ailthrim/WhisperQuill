#!/usr/bin/env bash
set -euo pipefail

# Ad-hoc signing works without an Apple Development certificate.
SIGNING_FLAGS=(
  CODE_SIGN_IDENTITY=-
  CODE_SIGNING_ALLOWED=YES
  CODE_SIGNING_REQUIRED=NO
)

xcodebuild build \
  -project WhisperQuill.xcodeproj \
  -scheme WhisperQuill \
  -configuration Debug \
  -destination 'platform=macOS,arch=arm64' \
  -derivedDataPath ./DerivedData \
  "${SIGNING_FLAGS[@]}"

xcodebuild test \
  -project WhisperQuill.xcodeproj \
  -scheme WhisperQuill \
  -configuration Debug \
  -destination 'platform=macOS,arch=arm64' \
  -derivedDataPath ./DerivedData \
  -only-testing:WhisperQuillTests \
  "${SIGNING_FLAGS[@]}"
