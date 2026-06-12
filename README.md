# 🗂️ Pinata File Storage Service

A simple Node.js service that uploads files to IPFS via Pinata and returns encrypted, hashed links.

## Features

- 📤 Upload files (images, documents, etc.) via REST API
- 🔗 Store in Pinata (IPFS) and get back an encrypted link
- 🔒 AES-CBC encryption with IV for each uploaded file
- 🔑 Short unique IDs for sharing
- 🌐 REST API for programmatic access
- 📋 Built-in web interface

## Railway Deployment

1. Push this repo to GitHub
2. Connect to Railway
3. Set environment variables:
   ```
   PINATA_JWT=your-pinata-jwt-token-here
   PORT=3001
   ```

## API Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/api/upload` | Upload a file (multipart/form-data) |
| GET | `/api/file/:shortId` | Get encrypted link metadata |
| GET | `/api/resolve/:shortId` | Decrypt and proxy the file |
| GET | `/api/files` | List all uploaded files |

## Response Format

```json
{
  "success": true,
  "shortId": "a1b2c3d4e5f60708",
  "encryptedUrl": "iv:encrypteddata",
  "ipfsHash": "QmXyZ...",
  "originalUrl": "https://gateway.pinata.cloud/ipfs/QmXyZ..."
}
```

## Local Development

```bash
npm install
cp .env.example .env
# Edit .env with your Pinata JWT
npm start
```

## Web Interface

The web interface is served at the root URL (`/`) of your Railway deployment.

## License

MIT