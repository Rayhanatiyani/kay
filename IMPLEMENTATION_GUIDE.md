# HR Perfect Mobile App - Implementation Guide

## Overview
This is a comprehensive Flutter mobile application for HR management system integrating with the HRPERFECT API backend.

## Features Implemented

### 1. **Authentication**
- Login page with API integration
- Session management with SharedPreferences
- Provider-based state management

### 2. **Dashboard**
- User profile display
- Quick navigation menu to all modules
- Logout functionality

### 3. **Leave/Congé Management**
- View all leaves
- Add new leave requests
- Status tracking (Validé, Rejeté, Demande, Annulé)

### 4. **Mission Management**
- View all missions
- Add new missions
- Track mission details (destination, dates, transportation)

### 5. **Loan Management**
- View active loans
- Track loan requests
- View amortization tables
- Request new loans
- Monthly payment tracking

### 6. **Payroll Management**
- View payslips
- Track net pay
- Payment method information
- Account details

### 7. **Personal Information**
- **Dependents**: View family members and dependents
- **Benefits**: View benefits in kind (company car, laptop, phone, etc.)
- **Sanctions**: View employee sanctions history
- **Formations**: View training history
- **Diplomas**: View educational background
- **Experiences**: View work experience

### 8. **Exit Requests**
- View exit/departure requests
- Add new exit requests
- Track request status

### 9. **Complaints/Réclamations**
- View all complaints
- Submit new complaints
- Track complaint status
- View complaint details

### 10. **Planning/Scheduling**
- View all planning/visits
- Add new planning items
- Execute planning
- Cancel planning
- Status tracking (Planifié, Annulé, Exécuté, Reporté)

## Project Structure

```
lib/
├── main.dart                 # App entry point with Provider setup
├── login_page.dart          # Login page with API authentication
├── models/                  # Data models
│   ├── user_model.dart
│   ├── leave_model.dart
│   ├── mission_model.dart
│   ├── loan_model.dart
│   ├── payslip_model.dart
│   ├── personal_info_model.dart
│   ├── exit_request_model.dart
│   ├── complaint_model.dart
│   └── planning_model.dart
├── services/               # API service
│   └── api_service.dart
├── providers/              # State management
│   └── auth_provider.dart
├── pages/                  # UI pages
│   ├── dashboard_page.dart
│   ├── leaves_page.dart
│   ├── missions_page.dart
│   ├── loans_page.dart
│   ├── payroll_page.dart
│   ├── personal_info_page.dart
│   ├── exit_requests_page.dart
│   ├── complaints_page.dart
│   └── planning_page.dart
└── widgets/               # Reusable widgets (for future use)
```

## Dependencies Used

```yaml
dependencies:
  flutter: sdk: flutter
  http: ^1.1.0              # HTTP client for API calls
  provider: ^6.0.0          # State management
  shared_preferences: ^2.2.2 # Local storage
  intl: ^0.19.0            # Internationalization
  dio: ^5.3.0              # HTTP client (added for future use)
  image_picker: ^1.0.4     # Image picking (for profile photos)
```

## API Integration

### Base URL
```
http://cloud.kaytechnology.com:1022/HRPERFECT/
```

### Authentication Endpoint
```
POST rhapi.do?do=authentificationMobile
Body: { "login": "...", "pwd": "..." }
```

### All Implemented Endpoints

| Feature | Endpoint | Method |
|---------|----------|--------|
| **Leave/Congé** |
| Get My Leaves | `rhapi.do?do=mesConges` | GET |
| Add Leave | `rhapi.do?do=addConges` | POST |
| **Missions** |
| Get Missions | `rhapi.do?do=missions` | GET |
| Add Mission | `rhapi.do?do=addMissions` | POST |
| **Loans** |
| Get Loan Requests | `rhapi.do?do=listDemandesPrets` | GET |
| Add Loan Request | `rhapi.do?do=addDemandesPrets` | POST |
| Get Loans | `rhapi.do?do=listPrets` | GET |
| Get Loan Amortization | `rhapi.do?do=detailPret&encryptedId=...` | GET |
| **Payroll** |
| Get Payslips | `rhapi.do?do=mesPaies` | GET |
| **Personal Info** |
| Get Dependents | `rhapi.do?do=mesPaersonnesAcharges` | GET |
| Get Benefits | `rhapi.do?do=mesAvantagesNatures` | GET |
| Get Sanctions | `rhapi.do?do=mesSanctions` | GET |
| Get Formations | `rhapi.do?do=mesFormations` | GET |
| Get Diplomas | `rhapi.do?do=mesDiplomes` | GET |
| Get Experiences | `rhapi.do?do=mesExperiences` | GET |
| **Exit Requests** |
| Get Exit Requests | `rhapi.do?do=demandesSorties` | GET |
| Add Exit Request | `rhapi.do?do=demandesSorties` | POST |
| **Complaints** |
| Get Complaints | `rhapi.do?do=reclamations` | GET |
| Add Complaint | `rhapi.do?do=addReclamations` | POST |
| **Planning** |
| Get Planning Types | `rhapi.do?do=getTypesPlannings` | GET |
| Get Plannings | `rhapi.do?do=listPlannings` | POST |
| Add Planning | `rhapi.do?do=addPlannings` | POST |
| Execute Planning | `rhapi.do?do=executerPlannings` | POST |
| Cancel Planning | `rhapi.do?do=annulerPlannings` | POST |

## Setup Instructions

### 1. Prerequisites
- Flutter SDK (>=3.0.0)
- Android Studio / Xcode for emulator
- Visual Studio Code or Android Studio IDE

### 2. Installation

```bash
# Navigate to project directory
cd key_technology

# Get all dependencies
flutter pub get

# Run the app
flutter run

# Or build APK for Android
flutter build apk --release

# Or build for iOS
flutter build ios --release
```

### 3. Configuration

The app is configured with:
- **API Base URL**: `http://cloud.kaytechnology.com:1022/HRPERFECT/`
- **Theme Color**: Blue (#1976D2)
- **State Management**: Provider
- **Local Storage**: SharedPreferences

## Usage Guide

### Login
1. Enter your username and password
2. Click "Connexion" button
3. Upon successful login, you'll be redirected to the dashboard

### Dashboard Navigation
- Click on any module card to navigate to that feature
- Use the logout button (top right) to sign out

### Adding Data
- Use the floating action button (+ button) in most pages to add new items
- Fill in the required fields and submit

### Viewing Details
- Tap on any item in the list to view details or perform actions
- Use chips to see status information

## Error Handling

The app includes comprehensive error handling:
- Network error messages displayed in snackbars
- Form validation for all input fields
- Loading states during API calls
- Graceful error recovery

## State Management Flow

```
LoginPage → AuthProvider.login() → API Call 
→ User saved to SharedPreferences 
→ Navigate to DashboardPage
```

## Future Enhancements

1. **Hierarchy Management**: Manager approval screens for leaves and exit requests
2. **Offline Mode**: Cache data locally for offline access
3. **Notifications**: Push notifications for request approvals
4. **Multi-language Support**: French/Arabic/English
5. **Advanced Filters**: Filter by date, status, department
6. **Export Functionality**: Export payslips and reports to PDF
7. **Biometric Authentication**: Fingerprint/Face ID login

## Testing

The app can be tested with:
- Android emulator: `flutter emulators --launch android_emulator`
- iOS simulator: `open -a Simulator`
- Physical device via USB

## Troubleshooting

### API Connection Issues
- Verify internet connection
- Check API URL configuration
- Enable/Disable SSL verification if needed (development only)

### Login Failures
- Verify credentials with backend
- Check if user account exists
- Ensure API server is running

### Data Loading Issues
- Check network connectivity
- Verify API endpoint responses
- Check SharedPreferences for cached data

## License

This project is proprietary to Kaye Technology. All rights reserved.

## Support

For issues or questions, contact the development team.

---

**Last Updated**: January 22, 2026
**Version**: 1.0.0
