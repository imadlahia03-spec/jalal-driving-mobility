# JALAL DRIVING MOBILITY — Flutter prototype 0.2.0

## Platforms
- Android phones and tablets.
- iPhone and iPad through the same Flutter project.

## Languages
- Arabic (RTL layout)
- French
- English

## Services
- Jalal Drive: passenger transport only; no parcel delivery.
- Ja Go Delivery: parcels, meals, vegetables, and store purchases.
- Ja Go Transport: furniture and goods using vans and trucks.

Initial launch cities: Salé, Rabat, Casablanca. Currency: Moroccan dirham (MAD).

## Run on Android
1. Install Flutter SDK and Android Studio.
2. Run `flutter pub get`.
3. Connect an Android phone or start an emulator.
4. Run `flutter run`.
5. For a Play Store bundle: `flutter build appbundle`.

## Run/build on iPhone (iOS)
Flutter supports iOS from this same source project, but compiling/signing an iOS app requires:
- A Mac computer running a supported macOS version.
- Xcode installed from Apple.
- Apple developer signing setup; App Store distribution generally requires Apple Developer Program membership.
- On the Mac, run `flutter doctor`, then `flutter pub get`, then `flutter build ios`.
- Open `ios/Runner.xcworkspace` in Xcode to configure signing, bundle identifier, capabilities, and archive for App Store Connect.

You cannot produce a signed iPhone App Store build directly on a Windows PC. The project source itself is cross-platform.

## Prototype limitations
This is an interface and demo request-flow prototype. It has no production backend, real accounts, driver verification, maps, live GPS, payments, dispatch, push notifications, or admin dashboard. Demo confirmations do not send real orders.

## Next milestones
1. Backend/API and database.
2. Phone authentication and customer/driver roles.
3. Driver onboarding and document review.
4. Maps, route estimates, and live location.
5. Driver offers/negotiation and fare calculation in MAD.
6. Admin dashboard, complaints, moderation, and audit logs.
7. Privacy policy, terms, safety testing, and Play Store/App Store release preparation.

Before launch, validate Moroccan transport, delivery, insurance, vehicle, and platform requirements for each service category.
