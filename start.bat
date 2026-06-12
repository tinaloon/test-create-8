@echo off
echo 🚀 Starting Pinata File Service...

:: Check if backend .env exists
if not exist "backend\.env" (
    echo ⚠️  backend\.env not found. Creating from template...
    copy "backend\.env.example" "backend\.env"
    echo 📝 Please edit backend\.env with your Pinata JWT token:
    echo    PINATA_JWT=your-pinata-jwt-token-here
    echo    Press Enter when ready...
    pause
)

echo 🔧 Installing dependencies...
call npm run install:all

echo 🌐 Starting services...
call npm run dev

echo 🎉 Services running!
echo Frontend: http://localhost:3000
echo Backend API: http://localhost:3001
echo.
echo 📚 API Endpoints:
echo   POST /api/upload - Upload file
echo   GET /api/file/:shortId - Get encrypted metadata
echo   GET /api/resolve/:shortId - Decrypt and proxy file
echo   GET /api/files - List all files

pause