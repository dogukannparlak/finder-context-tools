#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
export FCT_VERSION=$(cat VERSION)
export FCT_TEAM=${FCT_TEAM:-$(security find-certificate -c "Apple Development" -p 2>/dev/null | openssl x509 -noout -subject 2>/dev/null | sed -nE 's/.*OU *= *([A-Z0-9]{10}).*/\1/p')}
identity=-
if [[ -n "$FCT_TEAM" ]]; then identity="Apple Development"; team=$FCT_TEAM; else export FCT_TEAM=LOCALBUILD; fi
xcodegen generate
mode=${1:-install}
action=build
config=Release
if [[ $mode == test ]]; then action=test; config=Debug; fi
xcodebuild -quiet -scheme FinderContextTools -configuration "$config" -destination 'platform=macOS' \
  -derivedDataPath DerivedData DEVELOPMENT_TEAM="${team:-}" CODE_SIGN_IDENTITY="$identity" FCT_TEAM="$FCT_TEAM" "$action"
app=FinderContextTools.app
case "$mode" in
  test|build) exit 0 ;;
  install|run)
    if [[ -e /Applications/$app ]]; then echo "Already installed. Move the previous copy first."; exit 1; fi
    ditto "DerivedData/Build/Products/Release/$app" "/Applications/$app"
    if [[ $mode == run ]]; then open "/Applications/$app"; fi ;;
  *) exit 2 ;;
esac
