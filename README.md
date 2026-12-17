# Weather App (Flutter + GetX + MVC)

## Overview

This app shows current weather for predefined cities and lets you search other cities. It follows MVC with GetX:

- Model: `Weather`, `City`
- View: `HomePage`, `SearchPage`, `DetailsPage`
- Controller: `WeatherController`, `SearchController`

State management and navigation use GetX. Search history persists locally using Hive.

## Setup

1) Install Flutter and run a device/emulator.

2) Dependencies

```bash
flutter pub get
```

3) API key

- Open `lib/src/utils/api_config.dart` and set your key:

```dart
static const String openWeatherApiKey = 'YOUR_KEY_HERE'; // Replace locally with your OpenWeatherMap API key 
```

4) Run

```bash
flutter run
```

## Features

- Home: Kochi, Chennai, Delhi cards with temp and condition
- Search: search city, tap to view details, shows search history (Hive)
- Details: full weather info with pull-to-refresh

## Project Structure

- `lib/src/models/` — data models
- `lib/src/controllers/` — GetX controllers
- `lib/src/services/` — API integration
- `lib/src/views/` — UI pages
- `lib/src/routes/` — routes and pages

## Notes

- Uses OpenWeatherMap Current Weather API with metric units.
- Never commit a real API key. Keep local credentials out of version control; a distributed mobile client cannot reliably conceal embedded secrets. For production, consider a backend proxy with rate limits.

## Local verification

Run `flutter analyze` after installing dependencies. With a valid local API key and network connection, manually check:

- Home weather cards load for the predefined cities.
- Searching a known city opens its weather details.
- Pull-to-refresh updates the details view.
- Search history remains available after restarting the app.

For troubleshooting, check the API key and network connection for failed requests, city spelling for missing results, and API quota if requests are rate-limited. These are suggested checks, not recorded test results.

## Reproducing weather-related issues

When reporting an issue, include the Flutter version (`flutter --version`), target platform, city queried, and whether the failure occurs on initial load or refresh. Record the expected and actual behavior and any HTTP status available, but redact API keys and request URLs containing credentials. Use a known city and an intentionally invalid city to distinguish connectivity problems from lookup failures. Do not repeatedly retry rate-limited requests; wait according to the provider's guidance.

## Weather data presentation checks

When reviewing weather cards and details, compare the displayed city, temperature and units with the same API response. The API is configured for metric units, so temperature labels should communicate Celsius consistently. Include a negative temperature and a fractional temperature in future fixture-based tests to catch formatting assumptions. For search history, check that revisiting a city and restarting the app preserves the intended history behavior. These are proposed checks, not verified test outcomes.

## Network recovery checks

During manual verification, disable connectivity before refreshing weather details, then restore connectivity and retry. Check whether the UI distinguishes a failed refresh from an empty successful response and whether previously displayed data remains understandable. Record actual behavior before changing error handling.
