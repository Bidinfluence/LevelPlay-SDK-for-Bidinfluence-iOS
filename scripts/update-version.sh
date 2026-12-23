#!/bin/bash

# Script to update version across all files
# Usage: ./scripts/update-version.sh 1.0.0

set -e

VERSION=$1

if [ -z "$VERSION" ]; then
    echo "Usage: $0 <version>"
    echo "Example: $0 1.0.0"
    exit 1
fi

echo "Updating version to $VERSION..."

MANIFEST="Sources/LevelPlayMediationBidinfluenceAdapter/LevelPlayMediationBidinfluenceAdapterManifest.swift"
if [ -f "$MANIFEST" ]; then
    sed -i.bak "s/public static let adapterVersion = \".*\"/public static let adapterVersion = \"$VERSION\"/" "$MANIFEST"
    rm -f "$MANIFEST.bak"
    echo "Updated $MANIFEST (adapterVersion)"
fi

if [ -f "LevelPlayMediationBidinfluenceAdapter.podspec" ]; then
    sed -i.bak "s/spec.version.*=.*/spec.version      = \"$VERSION\"/" LevelPlayMediationBidinfluenceAdapter.podspec
    rm -f LevelPlayMediationBidinfluenceAdapter.podspec.bak
    echo "Updated LevelPlayMediationBidinfluenceAdapter.podspec"
fi

echo "Version $VERSION updated successfully!"
echo ""
echo "Next steps:"
echo "1. Review the changes: git diff"
echo "2. Commit the changes: git add . && git commit -m \"Update to version: v$VERSION\""
echo "3. Create and push tag: git tag v$VERSION && git push origin v$VERSION"
