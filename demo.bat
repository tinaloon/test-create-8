@echo off
echo 🧪 Pinata File Service API Demo
echo ==============================
echo.

set API_URL=http://localhost:3001

echo 🔍 Checking if server is running...
curl -s %API_URL%/api/files >nul 2>&1
if errorlevel 1 (
    echo ❌ Server not running. Please run 'npm run dev' first.
    pause
    exit /b 1
)

echo ✅ Server is running!
echo.

echo 📝 Creating test file...
echo This is a test file for Pinata File Service > test.txt
echo ✅ Test file created: test.txt
echo.

echo 📤 Uploading test file...
curl -X POST ^
  -F "file=@test.txt" ^
  -s ^
  %API_URL%/api/upload > response.json

findstr "success.*true" response.json >nul
if errorlevel 1 (
    echo ❌ Upload failed:
    type response.json
    del test.txt
    del response.json
    pause
    exit /b 1
)

echo ✅ Upload successful!
echo 📋 File metadata:
type response.json | findstr /R "shortId encryptedUrl ipfsHash"
echo.

echo 📊 Listing all files:
curl -s %API_URL%/api/files > files.json
type files.json
echo.

echo 🎉 Demo complete!
echo 🔗 Visit http://localhost:3000 to use the web interface
echo 📚 API documentation: http://localhost:3000

del test.txt
del response.json
del files.json
pause