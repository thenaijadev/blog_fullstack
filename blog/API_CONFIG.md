# API Configuration Guide

## Connecting Flutter App to NestJS Backend

The Flutter app is now configured to connect to the NestJS backend API.

## API Base URL Configuration

The API base URL is configured in:
```
lib/core/constants/api_constants.dart
```

### Default Configuration
- **Development**: `http://localhost:3000`
- **Production**: Update to your production server URL

### Changing the API URL

To change the API base URL, edit `lib/core/constants/api_constants.dart`:

```dart
class ApiConstants {
  // For local development
  static const String baseUrl = 'http://localhost:3000';
  
  // For Android emulator (use 10.0.2.2 instead of localhost)
  // static const String baseUrl = 'http://10.0.2.2:3000';
  
  // For iOS simulator (use localhost)
  // static const String baseUrl = 'http://localhost:3000';
  
  // For physical device (use your computer's IP address)
  // static const String baseUrl = 'http://192.168.1.100:3000';
  
  // For production
  // static const String baseUrl = 'https://api.yourdomain.com';
}
```

## Platform-Specific URLs

### Android Emulator
When testing on Android emulator, use:
```dart
static const String baseUrl = 'http://10.0.2.2:3000';
```

### iOS Simulator
When testing on iOS simulator, use:
```dart
static const String baseUrl = 'http://localhost:3000';
```

### Physical Device
When testing on a physical device, use your computer's local IP address:
```dart
static const String baseUrl = 'http://192.168.1.XXX:3000';
```

To find your IP address:
- **macOS/Linux**: Run `ifconfig` or `ip addr`
- **Windows**: Run `ipconfig`

## Running the Backend

Make sure your NestJS backend is running:

```bash
cd blog_backend
npm install --legacy-peer-deps
npm run start:dev
```

The backend should be running on `http://localhost:3000`

## API Endpoints

The app connects to these endpoints:

- `POST /auth/signup` - User registration
- `POST /auth/signin` - User login
- `POST /auth/signout` - User logout (requires JWT token)
- `GET /auth/me` - Get current user (requires JWT token)

## Authentication Flow

1. User signs up/signs in → Receives JWT token
2. Token is stored locally using SharedPreferences
3. Token is automatically included in subsequent API requests
4. Token is cleared on sign out

## Testing the Connection

1. Start the NestJS backend server
2. Run the Flutter app
3. Try signing up a new user
4. Check the backend console for incoming requests

## Troubleshooting

### Connection Refused
- Ensure the backend server is running
- Check if the port (3000) is correct
- Verify the API URL matches your setup

### CORS Errors
- The NestJS backend has CORS enabled
- If you see CORS errors, check `src/main.ts` in the backend

### Network Errors
- For physical devices, ensure both device and computer are on the same network
- Check firewall settings
- Verify the IP address is correct

## Dependencies Added

- `http: ^1.2.0` - HTTP client for API requests
- `shared_preferences: ^2.2.2` - Local storage for tokens and user data

