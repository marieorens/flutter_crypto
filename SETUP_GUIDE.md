# ShopVerse - Configuration Firebase & Google Maps

## 🔥 Configuration Firebase

Pour que l'authentification Google fonctionne, vous devez configurer Firebase :

### Étape 1 : Créer un projet Firebase

1. Allez sur [Firebase Console](https://console.firebase.google.com/)
2. Cliquez sur "Ajouter un projet"
3. Nommez votre projet "ShopVerse" (ou autre nom)
4. Suivez les étapes de création

### Étape 2 : Activer Google Sign-In

1. Dans Firebase Console, allez dans **Authentication**
2. Cliquez sur **Get Started**
3. Dans l'onglet **Sign-in method**, activez **Google**
4. Configurez l'email de support

### Étape 3 : Installer FlutterFire CLI

```bash
# Installer FlutterFire CLI globalement
dart pub global activate flutterfire_cli

# Vérifier l'installation
flutterfire --version
```

### Étape 4 : Configurer Firebase dans le projet

```bash
# Se placer dans le dossier du projet
cd c:\Setups\flutter_crypto

# Lancer la configuration
flutterfire configure

# Sélectionner votre projet Firebase
# Sélectionner les plateformes (Android, iOS)
```

Cette commande va :
- Générer automatiquement `lib/firebase_options.dart` avec vos vraies clés
- Configurer les fichiers Android et iOS

### Étape 5 : Configuration Android (Google Sign-In)

1. Téléchargez le fichier `google-services.json` depuis Firebase Console
2. Placez-le dans `android/app/google-services.json`
3. Vérifiez que `android/build.gradle` contient :

```gradle
dependencies {
    classpath 'com.google.gms:google-services:4.4.0'
}
```

4. Vérifiez que `android/app/build.gradle` contient :

```gradle
apply plugin: 'com.google.android.gms.google-services'
```

---

## 🗺️ Configuration Google Maps

### Étape 1 : Obtenir une clé API Google Maps

1. Allez sur [Google Cloud Console](https://console.cloud.google.com/)
2. Créez un nouveau projet ou sélectionnez un projet existant
3. Activez l'API **Maps SDK for Android** et **Maps SDK for iOS**
4. Allez dans **Credentials** → **Create Credentials** → **API Key**
5. Copiez votre clé API

### Étape 2 : Configuration Android

Éditez `android/app/src/main/AndroidManifest.xml` et ajoutez :

```xml
<manifest ...>
    <application ...>
        <!-- Google Maps API Key -->
        <meta-data
            android:name="com.google.android.geo.API_KEY"
            android:value="VOTRE_CLE_API_GOOGLE_MAPS"/>
    </application>
</manifest>
```

### Étape 3 : Configuration iOS

Éditez `ios/Runner/AppDelegate.swift` et ajoutez :

```swift
import GoogleMaps

@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GMSServices.provideAPIKey("VOTRE_CLE_API_GOOGLE_MAPS")
    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}
```

---

## ✅ Vérification

Après configuration, lancez l'application :

```bash
flutter run
```

Vous devriez voir :
- ✅ Écran de splash ShopVerse
- ✅ Écran de connexion avec boutons Google Sign-In
- ✅ Indicateur Bitcoin en temps réel (après connexion)
- ✅ Navigation vers le dashboard selon le rôle choisi

---

## 🐛 Troubleshooting

### Erreur "MissingPluginException"
```bash
flutter clean
flutter pub get
flutter run
```

### Erreur Firebase "No Firebase App"
Vérifiez que `firebase_options.dart` est bien généré et importé dans `main.dart`

### Google Sign-In ne fonctionne pas
- Vérifiez que `google-services.json` est bien placé
- Vérifiez les SHA-1/SHA-256 dans Firebase Console
- Ajoutez les empreintes de debug et release

### Bitcoin API ne répond pas
Vérifiez votre connexion internet et que l'URL CoinGecko est accessible
