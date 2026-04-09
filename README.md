# NanoBudget - Gestión de Presupuesto Personal

Aplicación móvil Flutter para gestión de presupuesto personal con Material Design 3.

## Características

- ✅ Dashboard con gasto total mensual
- ✅ Gráfico circular por categoría (fl_chart)
- ✅ Lista de movimientos recientes
- ✅ Agregar gastos via BottomSheet
- ✅ Persistencia local con SQLite (sqflite)
- ✅ Validación de formularios

## Estructura del Proyecto

```
lib/
├── models/expense.dart       # Modelo de datos
├── services/db_helper.dart  # CRUD de SQLite
├── widgets/expense_card.dart # Componente visual
└── main.dart                # App + Dashboard
```

## Requisitos

- Flutter SDK 3.x
- Dart 3.x
- Android SDK (para emulador Android)
- Xcode (para emulador iOS - macOS only)

## Instalación

```bash
# Instalar dependencias
flutter pub get

# Ejecutar análisis de código
flutter analyze

# Ejecutar tests
flutter test
```

## Ejecutar en Emulador

### Android

```bash
# Ver dispositivos disponibles
flutter devices

# Ejecutar en Android emulator
flutter run -d <device-id>

# O simplemente
flutter run
```

### iOS (macOS)

```bash
# Ver simulators disponibles
xcrun simctl list devices

# Ejecutar en simulator
flutter run -d <simulator-name>
```

## Construcción

### Debug APK

```bash
flutter build apk --debug
```

El archivo se genera en: `build/app/outputs/flutter-apk/app-debug.apk`

### Release APK

```bash
flutter build apk --release
```

### iOS (macOS)

```bash
flutter build ios --release
```

## Producción

Ver [PRODUCTION.md](PRODUCTION.md) para guía completa de producción.

### Build production APK

```bash
flutter build apk --release --obfuscate --split-per-abi
```

### Firmar APK para Play Store

1. Generar keystore:
   ```bash
   keytool -genkey -v -keystore nanobudget.keystore -alias nanobudget -keyalg RSA -keysize 2048 -validity 10000
   ```

2. Configurar `android/app/build.gradle`:
   ```gradle
   android {
       signingConfigs {
           release {
               storeFile file("nanobudget.keystore")
               storePassword "password"
               keyAlias "nanobudget"
               keyPassword "password"
           }
       }
   }
   ```

3. Build:
   ```bash
   flutter build apk --release
   ```

## Tecnologías

- **Flutter** - Framework UI
- **sqflite** - Base de datos local
- **fl_chart** - Gráficos
- **Provider** - Gestión de estado (opcional)

## Licencia

MIT License