# Application de Gestion Bancaire avec Flutter

## Description
Cette application mobile de gestion bancaire permet aux clients de consulter leur solde, effectuer des transferts d'argent et recevoir des notifications en temps réel. Un tableau de bord administrateur permet de gérer les comptes clients et superviser les opérations.

## Technologies Utilisées
- **Framework Mobile**: Flutter
- **Backend**: Firebase (Firestore, Authentication, Cloud Messaging)
- **Base de Données**: Firestore (NoSQL)
- **Design Patterns**: Observateur, Stratégie, Singleton, MVVM
- **Gestion d'État**: Provider

## Fonctionnalités

### Pour les Clients
- **Consultation du Solde**: Affichage en temps réel du solde des comptes
- **Transfert d'Argent**: Transferts entre comptes avec calcul automatique des frais selon la stratégie choisie
- **Historique des Transactions**: Consultation de l'historique des opérations
- **Notifications Push**: Réception de notifications pour les crédits reçus

### Pour les Administrateurs
- **Gestion des Comptes**: Création, suspension, réactivation et suppression de comptes
- **Supervision des Transactions**: Visualisation des transactions récentes
- **Tableau de Bord**: Graphiques et statistiques des opérations bancaires

## Architecture MVVM

### Modèle (Model)
- `User`: Représente un utilisateur (client ou admin)
- `Account`: Représente un compte bancaire
- `Transaction`: Représente une transaction bancaire
- Services: `AuthService`, `DatabaseService`, `NotificationService`

### Vue (View)
- `LoginView`: Écran de connexion/inscription
- `HomeView`: Écran principal client avec navigation
- `AccountDetailsView`: Détails des comptes
- `TransferView`: Interface de transfert d'argent
- `TransactionHistoryView`: Historique des transactions
- `AdminDashboardView`: Tableau de bord administrateur

### ViewModel
- `AuthViewModel`: Gestion de l'authentification
- `AccountViewModel`: Gestion des comptes et transactions

## Design Patterns Implémentés

### Singleton
- `AuthService`: Instance unique pour la gestion de l'authentification Firebase

### Stratégie
- `TransferFeeStrategy`: Interface pour calculer les frais de transfert
  - `StandardTransferFeeStrategy`: 1% de frais
  - `PremiumTransferFeeStrategy`: Pas de frais
  - `BusinessTransferFeeStrategy`: 0.5% de frais

### Observateur
- Notifications push via Firebase Cloud Messaging pour les crédits reçus

### MVVM
- Séparation claire entre la logique métier (ViewModel), l'interface utilisateur (View) et les données (Model)
- Utilisation de `ChangeNotifier` pour la réactivité

## Installation

1. **Prérequis**:
   - Flutter SDK installé
   - Compte Firebase configuré

2. **Configuration Firebase**:
   - Créer un projet Firebase
   - Activer Authentication, Firestore et Cloud Messaging
   - Télécharger `google-services.json` pour Android et `GoogleService-Info.plist` pour iOS
   - Configurer les règles Firestore pour la sécurité

3. **Installation**:
   ```bash
   flutter pub get
   flutter run
   ```

## Structure du Projet
```
lib/
├── models/
│   ├── user.dart
│   ├── account.dart
│   └── transaction.dart
├── views/
│   ├── login_view.dart
│   ├── home_view.dart
│   ├── account_details_view.dart
│   ├── transfer_view.dart
│   ├── transaction_history_view.dart
│   └── admin_dashboard_view.dart
├── viewmodels/
│   ├── auth_viewmodel.dart
│   └── account_viewmodel.dart
├── services/
│   ├── auth_service.dart
│   ├── database_service.dart
│   └── notification_service.dart
├── utils/
│   └── transfer_fee_strategy.dart
├── firebase_options.dart
└── main.dart
```

## Sécurité
- Authentification via Firebase Authentication
- Règles Firestore pour contrôler l'accès aux données
- Validation côté client et serveur des opérations sensibles

## Tests
- Tests unitaires pour les ViewModels
- Tests d'intégration pour les services Firebase
- Tests UI pour les principales fonctionnalités

## Déploiement
- Build Android: `flutter build apk`
- Build iOS: `flutter build ios`
- Distribution via stores respectifs

## Manuel Utilisateur

### Pour les Clients
1. **Connexion**: Utiliser email et mot de passe
2. **Consulter Solde**: Onglet "Compte" dans la navigation
3. **Effectuer un Transfert**: Onglet "Transfert", saisir numéro de compte et montant
4. **Voir Historique**: Onglet "Historique"

### Pour les Administrateurs
1. **Connexion**: Compte admin dédié
2. **Gérer Comptes**: Interface d'administration (à développer)
3. **Superviser Transactions**: Dashboard avec statistiques

## Améliorations Futures
- Implémentation complète du tableau de bord admin
- Graphiques avec charts_flutter
- Support multi-devises
- Intégration de paiements externes
- Tests plus complets
- CI/CD pipeline

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
