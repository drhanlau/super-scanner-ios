# Business Card Scanner - iOS App

A native iOS application that scans business cards and automatically extracts contact information using the Vision framework.

## Features

- **Camera Integration**: Take photos of business cards directly from the app
- **Photo Library Support**: Choose existing images from your photo library
- **Intelligent OCR**: Uses Apple's Vision framework for accurate text recognition
- **Smart Parsing**: Automatically extracts:
  - Name
  - Job Title
  - Company
  - Email Address
  - Phone Number
  - Website
  - Physical Address
- **Interactive Results**: Tap on extracted information to:
  - Call phone numbers
  - Send emails
  - Open websites
- **Clean UI**: Modern SwiftUI interface with intuitive user experience

## Requirements

- iOS 15.0 or later
- Xcode 15.0 or later
- Swift 5.0 or later
- Physical iOS device (camera required for photo capture)

## Installation

1. Clone the repository:
   ```bash
   git clone <repository-url>
   cd super-scanner-ios
   ```

2. Open the project in Xcode:
   ```bash
   open BusinessCardScanner/BusinessCardScanner.xcodeproj
   ```

3. Select your development team:
   - Click on the project in the Project Navigator
   - Select the "BusinessCardScanner" target
   - Go to "Signing & Capabilities"
   - Select your team from the dropdown

4. Connect your iOS device

5. Build and run the app (⌘R)

## Usage

1. **Launch the App**: Open Business Card Scanner on your device

2. **Capture or Select Image**:
   - Tap "Take Photo" to use the camera
   - Or tap "Choose from Library" to select an existing image

3. **View Results**: The app will automatically:
   - Extract text from the business card
   - Parse and organize the information
   - Display the results in a clean, organized format

4. **Interact with Information**:
   - Tap email addresses to compose an email
   - Tap phone numbers to initiate a call
   - Tap websites to open in Safari

## Project Structure

```
BusinessCardScanner/
├── BusinessCardScanner.xcodeproj/
│   └── project.pbxproj
└── BusinessCardScanner/
    ├── BusinessCardScannerApp.swift    # App entry point
    ├── Info.plist                       # App configuration & permissions
    ├── Assets.xcassets/                 # App assets
    ├── Models/
    │   └── BusinessCard.swift           # Data model & parsing logic
    ├── Services/
    │   └── BusinessCardScanner.swift    # OCR service using Vision
    └── Views/
        ├── ContentView.swift            # Main screen
        ├── CameraView.swift             # Camera & photo picker
        └── ResultView.swift             # Results display
```

## How It Works

### OCR with Vision Framework

The app uses Apple's Vision framework (`VNRecognizeTextRequest`) to perform on-device text recognition:

```swift
let request = VNRecognizeTextRequest { request, error in
    // Process recognized text
}
request.recognitionLevel = .accurate
request.usesLanguageCorrection = true
```

### Smart Parsing Algorithm

The `BusinessCard` model includes intelligent parsing logic that:

1. **Email Detection**: Uses regex to find email addresses
2. **Phone Detection**: Identifies phone numbers in various formats
3. **Website Detection**: Finds URLs and website addresses
4. **Name Detection**: First non-numeric line is typically the name
5. **Company Detection**: Looks for corporate suffixes (Inc., LLC, Ltd., etc.)
6. **Address Detection**: Identifies lines with street keywords

## Permissions

The app requires the following permissions (configured in Info.plist):

- **Camera Access**: `NSCameraUsageDescription`
  - "We need camera access to scan business cards and extract contact information"
- **Photo Library Access**: `NSPhotoLibraryUsageDescription`
  - "We need photo library access to select business card images"

## Privacy & Security

- All processing happens on-device
- No data is sent to external servers
- No storage of scanned business cards
- Images are processed in memory only

## Troubleshooting

### Camera not available
- Ensure you're running on a physical device (simulator doesn't have camera)
- Check that camera permissions are granted in Settings > Privacy > Camera

### Poor text recognition
- Ensure good lighting when taking photos
- Hold the camera steady and ensure the card is in focus
- The card should be flat and fully visible in the frame
- Try to avoid shadows and glare on the card

### Missing information
- The parsing algorithm uses heuristics that work best with standard business card formats
- Some non-standard layouts may require manual review of the raw text

## Future Enhancements

Potential improvements for future versions:

- [ ] Save contacts directly to iOS Contacts app
- [ ] History of scanned cards
- [ ] Export to VCF (vCard) format
- [ ] Support for multiple languages
- [ ] Batch scanning mode
- [ ] Cloud sync across devices
- [ ] QR code detection on business cards
- [ ] Machine learning model for better parsing accuracy

## Technical Details

- **Architecture**: MVVM with SwiftUI
- **Minimum Deployment**: iOS 15.0
- **Language**: Swift 5.0
- **Frameworks Used**:
  - SwiftUI (UI)
  - Vision (OCR)
  - VisionKit (Document scanning)
  - UIKit (Camera integration)

## License

This project is available for personal and commercial use.

## Support

For issues, questions, or contributions, please open an issue in the repository.

---

Built with ❤️ using SwiftUI and Apple's Vision Framework
