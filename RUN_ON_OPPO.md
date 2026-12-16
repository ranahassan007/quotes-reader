# Run Quotes Reader on Oppo (Windows)

```powershell
cd C:\Downloaded\Digiskills\quotes_reader

flutter config --jdk-dir="C:\Program Files\Android\Android Studio\jbr"
flutter clean
flutter pub get

flutter build apk --debug
adb devices
adb -s CPH2625 install -r build\app\outputs\flutter-apk\app-debug.apk
adb -s CPH2625 shell monkey -p com.ranahassan.quotes_reader -c android.intent.category.LAUNCHER 1
```
