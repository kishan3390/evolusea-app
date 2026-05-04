# DOR Starter
This instruction will guide you through the process of setting up a new project using the DOR Starter.

## Getting Started 🚀
1. Open Github.
2. Create new repository from template `evolusea_app`.
3. Clone the repository.
4. Run `flutter pub get`
5. Run `./tools/replace_name.sh <repository_name>` (name must be without numbers and in snake_case)
6. Open XCode and change names:
   - Runner -> General -> Identity -> Display Name
   - Runner -> Build Settings -> Product Bundle Identifier
   - Runner -> Build Settings -> Product Name
7. Create new project in firebase
   - Add 3 iOS apps staging, prod and dev
   - Download `GoogleService-Info.plist` for each environment and copy to folders `modules/app/ios/Runner/Firebase`
   - Add 3 Android apps staging, prod and dev
   - Download `google-services.json` and copy to folder `modules/app/android/app`
8. Setup Authentication by email and password in Firebase with email confirmation enabled
9. Setup Remote Config in Firebase and add parameters:
   - `maintenance_mode`: `{"maintenanceActive": false, "reviewAppVersion": "1.0.0"}`
   - `min_app_version`: `1.0.0`
   - `privacy_policy_url`: `https://www.thedroidsonroids.com/`
   - `terms_and_conditions_url`: `https://www.thedroidsonroids.com/`
   - `app_store_id`: `if you don't have it yet, you can enter anything and change it later`
   - `google_play_id`: `if you don't have it yet, you can enter anything and change it later`
   - `feature_flags`: `{"socialSignIn": true}`
10. Enable Firestore in Firebase
11. Run `melos bootstrap` to set up the monorepo dependencies
12. Delete this manual if everything works correctly