# Flutter Payment Flow

A minimal Flutter application implementing an inter-bank payment journey with 4 screens and API integration.

## Features

### Screens
1. **Greeting Screen** - Welcome screen with precapture API call
2. **Submit Screen** - Account selection and amount entry with validation
3. **Confirm Screen** - Transaction review with swipe-to-confirm
4. **Acknowledge Screen** - Success confirmation with transaction details

### API Calls
- `payment/precapture` - Called on greeting screen
- `payment/submit` - Called when submitting payment details
- `payment/confirm` - Called when swiping to confirm
- `payment/authorize` - Called to generate transaction ID

### Key Features
- Account balance validation
- Swipe gesture for payment confirmation
- Push notification simulation
- Mock account data with realistic balances
- Transaction timestamp tracking

## Project Structure

```
lib/
├── main.dart                    # App entry point
├── models/
│   └── account.dart            # Account and Transaction models
├── screens/
│   ├── greeting_screen.dart    # Screen 1: Welcome/Precapture
│   ├── submit_screen.dart      # Screen 2: Payment details
│   ├── confirm_screen.dart     # Screen 3: Swipe to confirm
│   └── acknowledge_screen.dart # Screen 4: Success confirmation
└── services/
    ├── payment_service.dart    # API service with mock implementations
    └── notification_service.dart # Push notification simulation
```

## Running the App

```bash
flutter pub get
flutter run
```

## Testing

```bash
flutter test
flutter analyze
```

## Payment Flow

1. **Start** → Tap "Next" → Calls `payment/precapture`
2. **Select Accounts** → Choose From/To accounts and amount → Calls `payment/submit`
3. **Review** → Swipe to confirm → Calls `payment/confirm`
4. **Complete** → Shows transaction ID → Calls `payment/authorize` + Push notification

## Mock Data

The app includes 3 mock accounts:
- Savings Account: $5,000
- Checking Account: $2,500  
- Business Account: $10,000

All API calls are simulated with 1-second delays for realistic UX.
