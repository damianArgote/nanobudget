# Guía de Producción - NanoBudget

## Preparación del Entorno

### Requisitos
- Flutter SDK 3.x
- Android SDK (API 21+)
- Keystore para firmar APK

### Verificar dependencias

```bash
flutter doctor
```

Deberías ver:
- ✓ Flutter SDK
- ✓ Android toolchain
- ✓ VS Code / Android Studio (opcional)

---

## Build para Producción

### 1. Debug APK (Testing)

```bash
flutter build apk --debug
```

Ubicación: `build/app/outputs/flutter-apk/app-debug.apk`

### 2. Release APK (Producción)

```bash
flutter build apk --release
```

Ubicación: `build/app/outputs/flutter-apk/app-release.apk`

### 3. Build optimizado (con obfuscation)

```bash
flutter build apk --release --obfuscate --split-per-abi
```

Esto genera:
- `app-armeabi-v7a-release.apk`
- `app-arm64-v8a-release.apk`
- `app-x86_64-release.apk`

---

## Configuración para Play Store

### 1. Generar Keystore

```bash
keytool -genkey -v \
  -keystore nanobudget.keystore \
  -alias nanobudget \
  -keyalg RSA \
  -keysize 2048 \
  -validity 10000
```

Guarda este archivo en un lugar seguro!

### 2. Configurar signing

Editar `android/app/build.gradle`:

```gradle
android {
    ...
    signingConfigs {
        release {
            storeFile file("nanobudget.keystore")
            storePassword "TU_PASSWORD"
            keyAlias "nanobudget"
            keyPassword "TU_PASSWORD"
        }
    }
    buildTypes {
        release {
            signingConfig signingConfigs.release
            minifyEnabled true
            shrinkResources true
            proguardFiles getDefaultProguardFile('proguard-android-optimize.txt'), 'proguard-rules.pro'
        }
    }
}
```

**IMPORTANTE**: No commitees el keystore ni passwords. Usa variables de entorno:

```gradle
def keystorePassword = System.getenv("KEYSTORE_PASSWORD")
def keyPassword = System.getenv("KEY_PASSWORD")
```

### 3. ProGuard Rules

Crear `android/app/proguard-rules.pro`:

```proguard
# Flutter
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.**  { *; }
-keep class io.flutter.util.**  { *; }
-keep class io.flutter.view.**  { *; }
-keep class io.flutter.**  { *; }
-keep class io.flutter.plugins.**  { *; }

# sqflite
-keep class com.tekartik.sqflite.** { *; }

# fl_chart
-keep class dev.fluttercommunity.plus.** { *; }

# Keep model classes
-keep class lib.models.** { *; }
```

### 4. Version y App ID

Editar `android/app/build.gradle`:

```gradle
defaultConfig {
    applicationId "com.yourcompany.nanobudget"
    versionCode 1
    versionName "1.0.0"
}
```

---

## Play Store Deployment

### 1. Preparar assets

- App icon: 512x512 PNG
- Screenshots: varies by device type
- Feature graphic: 1024x500 PNG

### 2. Release en Play Console

1. Ir a Google Play Console
2. Crear app → Nombre, idioma
3. Completar "App content"
4. Upload APK (Release)
5. Configurar pricing & distribution
6. Release to production

### 3. App Bundle (opcional)

```bash
flutter build appbundle --release
```

Genera: `build/app/outputs/bundle/release/app.aab`

El AAB es preferido sobre APK porque Google optimiza para cada dispositivo.

---

## iOS (macOS)

### 1. Build para simulator

```bash
flutter build ios --simulator --no-codesign
```

### 2. Build para App Store

```bash
# Requiere cuenta Apple Developer
flutter build ipa
```

### 3. Submit via Xcode

1. Abrir `ios/Runner.xcworkspace`
2. Product → Archive
3. Submit to App Store

---

## Optimizaciones

### Reducir tamaño APK

```yaml
# pubspec.yaml
flutter:
  assets:
    - assets/images/
    
  # No incluir fonts que no usas
  fonts:
    - family: Roboto
      fonts:
        - asset: fonts/Roboto-Regular.ttf
```

### Enable R8 (minification)

```gradle
android {
    buildTypes {
        release {
            minifyEnabled true
            shrinkResources true
        }
    }
}
```

---

## Troubleshooting

### APK muy grande?

```bash
# Ver tamaño
du -h build/app/outputs/flutter-apk/*.apk

# Análisis
flutter build apk --release --analyze-size
```

Soluciones:
- Usar App Bundle en vez de APK
- Habilitar R8 minification
- Remover assets no usados
- Usar `flutter build apk --split-per-abi`

### Error de firma?

```bash
# Verificar keystore
keytool -list -keystore nanobudget.keystore
```

### Install failed?

```bash
# Uninstall old version first
adb uninstall com.yourcompany.nanobudget
adb install app-release.apk
```

---

## CI/CD (GitHub Actions)

```yaml
# .github/workflows/build.yml
name: Build APK

on:
  push:
    branches: [main]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: subosito/flutter-action@v2
      - run: flutter pub get
      - run: flutter build apk --release
      - uses: actions/upload-artifact@v3
        with:
          name: apk
          path: build/app/outputs/flutter-apk/app-release.apk
```

---

## Checklist Pre-Production

- [ ] Tests pasan (`flutter test`)
- [ ] Análisis sin errores (`flutter analyze`)
- [ ] Version incrementada
- [ ] Keystore configurado
- [ ] ProGuard rules aplicadas
- [ ] App Bundle generado
- [ ] Screenshots preparados
- [ ] Play Store listing completado
- [ ] Testing en device real