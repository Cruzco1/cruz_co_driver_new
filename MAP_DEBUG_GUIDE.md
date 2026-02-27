# Google Maps Debug Guide

## Current Status
The app has been configured with proper Google Maps integration, but maps are still not showing everywhere. Here are the potential issues and solutions:

## ✅ Completed Fixes

1. **API Key Configuration**
   - ✅ Android: API key is properly set in `AndroidManifest.xml`
   - ✅ iOS: API key is now properly configured in `AppDelegate.swift`
   - ✅ Dart: API key is defined in `ApiConstants.googleMapsApiKey`

2. **Permission Configuration**
   - ✅ Android: Location permissions in `AndroidManifest.xml`
   - ✅ iOS: Location usage descriptions added to `Info.plist`

3. **Map Initialization**
   - ✅ All map widgets now use valid default coordinates (San Francisco: 37.7749, -122.4194)
   - ✅ Added error handling and fallback UI in `CustomGoogleMap`
   - ✅ Added debug logging throughout map components

4. **Dependencies**
   - ✅ google_maps_flutter: ^2.10.1 in pubspec.yaml
   - ✅ play-services-maps:18.1.0 in Android build.gradle

## 🔍 Debugging Steps

### 1. Test with Debug Map Widget
- Launch the app and tap the floating map icon in HomeView
- This opens `TestMapWidget` with comprehensive debugging
- Check the status messages and debug console output

### 2. Check Console Logs
Look for these debug messages:
```
CustomGoogleMap: API Key being used: AIzaSyDmhL...
HomeView: Using target location: LatLng(37.7749, -122.4194)
CustomGoogleMap: Creating GoogleMap with position: LatLng(37.7749, -122.4194)
TestMapWidget: Map created successfully!
```

### 3. Common Issues & Solutions

#### Issue: Maps show gray/blank tiles
**Possible Causes:**
- API key doesn't have Maps SDK enabled
- Billing not enabled on Google Cloud Console
- API key restrictions are too strict

**Solution:**
1. Go to Google Cloud Console > APIs & Services > Credentials
2. Check API key restrictions - make sure Maps SDK for Android/iOS are enabled
3. Enable billing if not already done

#### Issue: "Null initialCameraPosition" error
**Status:** ✅ FIXED - All map widgets now provide valid coordinates

#### Issue: Maps work in debug but not release
**Possible Causes:**
- Release keystore fingerprint not added to API key
- Proguard/R8 stripping required classes

**Solution:**
1. Get release SHA-1 fingerprint: `keytool -list -v -keystore app.keystore`
2. Add to API key restrictions in Google Cloud Console

#### Issue: Location permission denied
**Status:** ✅ FIXED - TestMapWidget now checks and requests permissions

### 4. API Key Validation
To test if your API key works:
1. Open browser: `https://maps.googleapis.com/maps/api/staticmap?center=37.7749,-122.4194&zoom=13&size=600x300&key=YOUR_API_KEY`
2. Replace YOUR_API_KEY with actual key
3. Should show San Francisco map image

### 5. Device-Specific Issues

#### Real Device vs Emulator
- Some emulators don't support Google Play Services
- Test on real device if emulator shows issues
- Make sure emulator has Google APIs (not just Android)

#### Network Issues
- Check device internet connection
- Corporate networks might block Google services
- Try different network if maps don't load

## 🚀 Next Steps

1. **Test the Debug Widget:**
   - Tap the floating map button in HomeView
   - Check permission status and location detection
   - Verify map creation success

2. **Check All Map Locations:**
   - HomeView main map
   - Search address screen
   - Any other map components

3. **Review Console Output:**
   - Look for error messages
   - Check API key usage logs
   - Verify proper initialization

4. **Google Cloud Console Check:**
   - Verify Maps SDK for Android is enabled
   - Verify Maps SDK for iOS is enabled (if testing iOS)
   - Check quota usage and billing status

## 📱 Testing Commands

```bash
# Clean build
flutter clean && flutter pub get

# Run with verbose logging
flutter run -v

# Check connected devices
flutter devices

# Check doctor
flutter doctor -v
```

## 🔧 Files Modified

- `lib/app_modules/home/view/home_view.dart` - Added debug map and proper initialization
- `lib/utils/Widgets/custom_google_map.dart` - Added error handling and debug logs
- `lib/test_map_widget.dart` - Comprehensive test widget
- `android/app/src/main/AndroidManifest.xml` - API key and permissions
- `ios/Runner/AppDelegate.swift` - iOS API key configuration
- `ios/Runner/Info.plist` - iOS permissions and platform views

## ⚠️ Important Notes

1. **API Key Security:** Current API key is visible in code. Consider using environment variables for production.

2. **Location Permissions:** The app requests location permissions. Make sure to handle denied permissions gracefully.

3. **Network Requirements:** Google Maps requires internet connection. Test on different networks.

4. **Platform Support:** Make sure you're testing on devices/emulators with Google Play Services.

## 🆘 If Maps Still Don't Show

1. Check the TestMapWidget debug output
2. Verify API key has proper restrictions and enabled services
3. Test on different device/network
4. Check Google Cloud Console quota usage
5. Try creating a new API key if current one has issues
