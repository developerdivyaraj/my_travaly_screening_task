# My Travely Screening Task

A Flutter application for hotel search and booking with Google Sign In integration.

## Features

### 1. Google Sign In/Sign Up (Page 1)
- Frontend-only implementation for Google Authentication
- Clean, modern UI with Google Sign In button
- Alternative email-based authentication option
- Location: `/googleSignIn`

### 2. Home Page - Hotel List (Page 2)
- Display list of available hotels
- Search functionality by hotel name, city, state, or country
- Real-time filtering of search results
- Sample hotel data included for demo purposes
- Location: `/home`

### 3. Search Results (Page 3)
- Displays search results fetched from API or filtered hotels
- Pagination support for efficient result loading
- Pull-to-refresh functionality
- Hotel details card with image, rating, and pricing
- Location: `/searchResults`

## Project Structure

```
lib/
├── app/                    # App-level configuration
│   ├── app_routes.dart     # Route definitions
│   └── app_const.dart       # App constants and API config
├── data/
│   ├── network/
│   │   ├── client/
│   │   │   └── api_client.dart      # API endpoints
│   │   ├── models/
│   │   │   └── hotel_model.dart     # Hotel data model
│   │   └── repository/
│   │       └── hotel_repository.dart # Hotel API calls
├── ui/
│   ├── google_sign_in/     # Google Sign In page
│   ├── home/               # Home page with hotel list
│   ├── search_results/     # Search results with pagination
│   ├── login/              # Login page
│   └── widgets/           # Reusable UI components
└── utils/                  # Utility classes
```

## API Configuration

- **Base URL**: `https://api.mytravaly.com/public/v1`
- **Auth Token**: `71523fdd8d26f585315b4233e39d9263`
- **Documentation**: Available on Postman

## Dependencies

Key dependencies added for this task:
- `google_sign_in: ^7.2.0` - Google Authentication
- Existing dependencies: GetX, HTTP client, etc.

## Getting Started

1. Install dependencies:
   ```bash
   flutter pub get
   ```

2. Run the app:
   ```bash
   flutter run
   ```

## Navigation

- **Splash Screen** (/) → On app launch
- **Google Sign In** (/googleSignIn) → Authentication page
- **Home** (/home) → Hotel list with search
- **Search Results** (/searchResults) → Filtered hotel results with pagination
- **Login** (/loginPage) → Email-based login

## Google Sign In Setup

**Important**: Before running the app, you need to configure Google Sign In credentials.

See [GOOGLE_SIGNIN_SETUP.md](GOOGLE_SIGNIN_SETUP.md) for detailed setup instructions.

Quick setup:
1. Get SHA-1 fingerprint for Android
2. Create OAuth Client IDs in Google Cloud Console
3. Add SHA-1 and package name to Android credentials
4. Update iOS `Info.plist` with REVERSED_CLIENT_ID

## Implementation Notes

1. **Google Sign In**: Full implementation using `google_sign_in` package version 7.2.0
2. **Hotel Data**: Sample data included to demonstrate functionality
3. **Pagination**: Implemented for efficient data loading in search results
4. **Search**: Supports filtering by name, city, state, or country
5. **Architecture**: Follows existing project structure with GetX for state management

## Additional Features

- Responsive UI with ScreenUtil
- Loading indicators
- Error handling
- Toast notifications
- Pull-to-refresh functionality
- Hotel images with placeholder handling
- Rating display with stars
- Price information display
