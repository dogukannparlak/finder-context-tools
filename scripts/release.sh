#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
version=$(cat VERSION)
scripts/build.sh build
mkdir -p dist
stage=$(mktemp -d)
ditto DerivedData/Build/Products/Release/FinderContextTools.app "$stage/FinderContextTools.app"
ln -s /Applications "$stage/Applications"
cd dist
image="FinderContextTools-$version.dmg"
hdiutil create -volname "Finder Context Tools" -srcfolder "$stage" -format UDZO "$image"
shasum -a 256 "$image" > SHA256SUMS
shasum -a 256 -c SHA256SUMS
