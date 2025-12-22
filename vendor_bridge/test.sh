#!/bin/bash
# Path to the vendor's binary within the xcframework
BINARY_PATH="./ios/Frameworks/nfc_manager.xcframework/ios-arm64/nfc_manager.framework/nfc_manager"

echo "🔍 Scanning Vendor Binary for Entry Points..."

# 1. Look for symbols containing 'main'
echo "--- Potential Entry Points ---"
nm -gU "$BINARY_PATH" | grep -i "_main"

# 2. Look for the 'package' URI if they used a non-default one
echo ""
echo "--- Potential Package URIs ---"
strings "$BINARY_PATH" | grep "package:" | head -n 10
