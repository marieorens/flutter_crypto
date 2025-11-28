# 🛍️ ShopVerse - Marketplace Bitcoin en Temps Réel

**ShopVerse** est une marketplace mobile révolutionnaire construite avec Flutter où le prix des produits évolue en temps réel selon le cours du Bitcoin ! 🚀₿

## ✨ Fonctionnalités Principales

### 🔐 Authentification Multi-Rôles
- **Google Sign-In** avec Firebase Authentication
- **3 rôles utilisateurs** : Admin, Commerçant, Client
- Redirection automatique vers le dashboard approprié

### ₿ Bitcoin en Temps Réel
- Mise à jour du prix BTC **toutes les 30 secondes** via CoinGecko API
- Détection automatique des tendances (📈 Hausse / 📉 Baisse / ➡️ Stable)
- Indicateur visuel coloré (Vert/Rouge/Jaune)
- Mécanisme de verrou : **un seul changement de prix par cycle de 30s**

### 🏪 Espace Commerçant
- Création et gestion de boutiques avec **géolocalisation GPS**
- Ajout de produits avec prix en USD (converti auto en BTC)
- Stockage d'images local
- Notifications push lors des ventes

### 🛒 Espace Client
- Navigation des boutiques en **liste** ou **carte interactive** (Google Maps)
- Système de **favoris**
- **Panier d'achat** avec prix BTC en temps réel
- Historique des achats
- Calcul de distance avec les boutiques

### 👨‍💼 Espace Admin
- Dashboard centralisé
- Gestion complète des utilisateurs, boutiques et produits
- Audit de toutes les transactions

### 🎮 Fonctionnalités Bonus (À venir)
- Mini-jeu crypto après achat
- Loot Box lors de chute BTC > 3%
- Mode adaptatif intelligent (dark/light selon BTC)
- Leaderboard commerçants/clients

## 🚀 Installation

### Prérequis
- Flutter SDK (>=3.9.2)
- Firebase CLI
- FlutterFire CLI
- Compte Google Cloud (pour Google Maps)

### Étapes

1. **Cloner le projet**
```bash
git clone <votre-repo>
cd flutter_crypto
```

2. **Installer les dépendances**
```bash
flutter pub get
```

3. **Configurer Firebase**
Suivez le guide détaillé dans [SETUP_GUIDE.md](SETUP_GUIDE.md)

```bash
# Installer FlutterFire CLI
dart pub global activate flutterfire_cli

# Configurer Firebase
flutterfire configure
```

4. **Configurer Google Maps**
- Obtenez une clé API Google Maps
- Ajoutez-la dans `AndroidManifest.xml` et `AppDelegate.swift`
- Voir [SETUP_GUIDE.md](SETUP_GUIDE.md) pour les détails

5. **Lancer l'application**
```bash
flutter run
```

## 📁 Architecture du Projet

```
lib/
├── core/
│   ├── constants/          # Constantes globales
│   └── widgets/            # Widgets réutilisables
├── data/
│   ├── models/             # Modèles de données
│   └── services/           # Services (API, DB, Auth)
├── presentation/
│   ├── providers/          # State management (Provider)
│   └── screens/            # Écrans UI
│       ├── admin/
│       ├── auth/
│       ├── merchant/
│       └── client/
└── main.dart               # Point d'entrée
```

## 🛠️ Technologies Utilisées

- **Flutter** - Framework UI
- **Firebase Auth** - Authentification Google
- **SQLite** - Base de données locale
- **Provider** - Gestion d'état
- **Google Maps** - Cartographie
- **CoinGecko API** - Prix Bitcoin en temps réel
- **Geolocator** - Géolocalisation GPS

## 📊 État du Projet

✅ **Phase 1** : Architecture & Configuration  
✅ **Phase 2** : Authentification & Rôles  
✅ **Phase 3** : Bitcoin en Temps Réel  
🚧 **Phase 4** : Espace Commerçant (en cours)  
⏳ **Phase 5** : Espace Client  
⏳ **Phase 6** : Espace Admin  
⏳ **Phase 7** : Notifications & Emails  
⏳ **Phase 8** : Fonctionnalités Bonus  

## 📝 Licence


