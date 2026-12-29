#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
export FCT_VERSION=$(cat VERSION)
export FCT_TEAM=${FCT_TEAM:-$(security find-certificate -c "Apple Development" -p 2>/dev/null | openssl x509 -noout -subject 2>/dev/null | sed -nE 's/.*OU *= *([A-Z0-9]{10}).*/\1/p')}
identity=-
if [[ -n "$FCT_TEAM" ]]; then identity="Apple Development"; team=$FCT_TEAM; else export FCT_TEAM=LOCALBUILD; fi
xcodegen generate
mode=${1:-install}
extra=("FCT_SCHEME=fct-action")
if [[ $mode == preview || $mode == preview-build ]]; then
  extra=("FCT_SUFFIX=.Preview" "FCT_LABEL= Preview" "FCT_SCHEME=fct-preview")
fi
scheme=FinderContextTools
action=build
config=Release
if [[ $mode == test ]]; then action=test; config=Debug; scheme=CoreTests; fi
xcodebuild -quiet -scheme "$scheme" -configuration "$config" -destination 'platform=macOS' \
  -derivedDataPath DerivedData DEVELOPMENT_TEAM="${team:-}" CODE_SIGN_IDENTITY="$identity" FCT_TEAM="$FCT_TEAM" "${extra[@]}" "$action"
app=FinderContextTools.app
case "$mode" in
  test|build|preview-build) exit 0 ;;
  preview)
    bundle="$PWD/DerivedData/Build/Products/Release/$app"
    pluginkit -a "$bundle/Contents/PlugIns/FinderIntegration.appex"
    open "$bundle" ;;
  install|run)
    if [[ -e /Applications/$app ]]; then echo "Already installed. Move the previous copy first."; exit 1; fi
    ditto "DerivedData/Build/Products/Release/$app" "/Applications/$app"
    if [[ $mode == run ]]; then open "/Applications/$app"; fi ;;
  *) exit 2 ;;
esac
