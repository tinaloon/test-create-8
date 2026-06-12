#!/bin/bash

# Demo script for Pinata File Service API

API_URL="http://localhost:3001"

echo "🧪 Pinata File Service API Demo"
echo "=================================="
echo

# Check if server is running
echo "🔍 Checking if server is running..."
if ! curl -s $API_URL/api/files > /dev/null; then
    echo "❌ Server not running. Please run 'npm run dev' first."
    exit 1
fi

echo "✅ Server is running!"
echo

# Create a test file
echo "📝 Creating test file..."
echo "This is a test file for Pinata File Service" > test.txt
echo "✅ Test file created: test.txt"
echo

# Upload the file
echo "📤 Uploading test file..."
RESPONSE=$(curl -X POST \
  -F "file=@test.txt" \
  -s \
  $API_URL/api/upload)

if echo "$RESPONSE" | grep -q "success.*true"; then
    SHORT_ID=$(echo "$RESPONSE" | jq -r '.shortId')
    ENCRYPTED_URL=$(echo "$RESPONSE" | jq -r '.encryptedUrl')
    IPFS_HASH=$(echo "$RESPONSE" | jq -r '.ipfsHash')
    
    echo "✅ Upload successful!"
    echo "   Short ID: $SHORT_ID"
    echo "   Encrypted URL: $ENCRYPTED_URL"
    echo "   IPFS Hash: $IPFS_HASH"
    echo
    
    # Get file metadata
    echo "📋 Getting file metadata..."
    METADATA=$(curl -s "$API_URL/api/file/$SHORT_ID")
    echo "$METADATA" | jq .
    echo
    
    # List all files
    echo "📊 Listing all files..."
    ALL_FILES=$(curl -s "$API_URL/api/files")
    echo "$ALL_FILES" | jq .
    
    echo
    echo "🎉 Demo complete!"
    echo "🔗 Visit http://localhost:3000 to use the web interface"
    echo "📚 API documentation: http://localhost:3000"
    
    # Clean up
    rm test.txt
else
    echo "❌ Upload failed:"
    echo "$RESPONSE"
    rm test.txt
fi