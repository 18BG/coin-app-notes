# 🔧 Configuration des Variables d'Environnement

## 📋 Créer le fichier .env

Crée un fichier `.env` à la racine du projet avec le contenu suivant :

```env
# =====================================================
# CONFIGURATION SUPABASE
# =====================================================

# URL de ton projet Supabase
SUPABASE_URL=https://your-project-id.supabase.co

# Clé anonyme publique (pour l'app Flutter)
SUPABASE_ANON_KEY=your-anon-key-here

# =====================================================
# CONFIGURATION API PAIEMENT
# =====================================================

# Orange Money API
ORANGE_MONEY_API_KEY=your_orange_money_api_key
ORANGE_MONEY_MERCHANT_ID=your_merchant_id
ORANGE_MONEY_API_URL=https://api.orange.com

# Wave API (alternative)
WAVE_API_KEY=your_wave_api_key
WAVE_API_URL=https://api.wave.com

# Moov Money API (alternative)
MOOV_MONEY_API_KEY=your_moov_money_api_key
MOOV_MONEY_API_URL=https://api.moov.com

# =====================================================
# CONFIGURATION BLOCKCHAIN
# =====================================================

# Tron Network (pour USDT/TRX)
TRON_NETWORK_URL=https://api.trongrid.io
TRONGRID_API_KEY=your_trongrid_api_key

# Ethereum Network (pour ETH)
ETHEREUM_NETWORK_URL=https://mainnet.infura.io/v3/your_infura_key
INFURA_API_KEY=your_infura_api_key

# Bitcoin Network
BITCOIN_NETWORK_URL=https://blockstream.info/api

# =====================================================
# CONFIGURATION APP
# =====================================================

# Nom et version de l'app
APP_NAME=MSWAP
APP_VERSION=1.0.0
ENVIRONMENT=development

# Configuration des notifications
PUSH_NOTIFICATIONS_ENABLED=true
FCM_SERVER_KEY=your_fcm_server_key

# =====================================================
# CONFIGURATION SÉCURITÉ
# =====================================================

# Clé de chiffrement pour les données sensibles
ENCRYPTION_KEY=your_32_character_encryption_key_here

# JWT Secret (pour l'authentification backend)
JWT_SECRET=your_jwt_secret_here
```

## 🔐 Variables pour le Backend (À NE PAS METTRE DANS L'APP FLUTTER)

```env
# =====================================================
# CONFIGURATION BACKEND (SÉPARÉ)
# =====================================================

# Clé de service Supabase (BACKEND UNIQUEMENT)
SUPABASE_SERVICE_ROLE_KEY=your-service-role-key

# HD Wallet (BACKEND UNIQUEMENT - À SÉCURISER)
MASTER_SEED_PHRASE=your_seed_phrase_here
HD_WALLET_DERIVATION_INDEX=0

# =====================================================
# CONFIGURATION MONITORING
# =====================================================

# Logs et monitoring
LOG_LEVEL=info
SENTRY_DSN=your_sentry_dsn

# Slack/Discord pour les alertes
SLACK_WEBHOOK_URL=your_slack_webhook_url
DISCORD_WEBHOOK_URL=your_discord_webhook_url

# =====================================================
# CONFIGURATION EMAIL
# =====================================================

# SMTP pour les notifications email
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USER=your_email@gmail.com
SMTP_PASSWORD=your_app_password
```

## 🚨 Règles de Sécurité

### ✅ À FAIRE :

1. **Créer** le fichier `.env` avec tes vraies clés
2. **Ajouter** `.env` au `.gitignore`
3. **Utiliser** des variables d'environnement en production
4. **Sécuriser** les clés API et seed phrases
5. **Faire** des backups réguliers des clés

### ❌ À NE PAS FAIRE :

1. **Ne jamais** commiter le fichier `.env` dans Git
2. **Ne jamais** partager tes clés API
3. **Ne jamais** mettre de seed phrases dans l'app Flutter
4. **Ne jamais** utiliser les mêmes clés en dev et prod

## 📱 Configuration dans l'App Flutter

Dans `lib/main.dart`, ajoute :

```dart
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async {
  // Charger les variables d'environnement
  await dotenv.load(fileName: ".env");

  // Initialiser Supabase
  await SupabaseService.initialize();

  runApp(MyApp());
}
```

## 🔧 Obtention des Clés

### 1. Supabase

1. Va dans ton projet Supabase
2. Settings > API
3. Copie Project URL et anon key

### 2. Orange Money API

1. Contacte Orange Money Business
2. Demande un compte développeur
3. Obtiens tes clés API

### 3. TronGrid API

1. Va sur [trongrid.io](https://trongrid.io)
2. Crée un compte
3. Obtiens ta clé API

### 4. Infura API

1. Va sur [infura.io](https://infura.io)
2. Crée un compte
3. Crée un projet
4. Obtiens ta clé API

## 🧪 Test de Configuration

Crée un fichier de test pour vérifier que tout fonctionne :

```dart
// test_env.dart
import 'package:flutter_dotenv/flutter_dotenv.dart';

void testEnvironmentVariables() {
  print('SUPABASE_URL: ${dotenv.env['SUPABASE_URL']}');
  print('SUPABASE_ANON_KEY: ${dotenv.env['SUPABASE_ANON_KEY']}');
  print('APP_NAME: ${dotenv.env['APP_NAME']}');
}
```

## 📞 Support

Si tu as des problèmes :

1. Vérifie que le fichier `.env` existe
2. Vérifie que les clés sont correctes
3. Vérifie que `.env` est dans `.gitignore`
4. Redémarre l'app après modification

**N'oublie pas : Sécurité d'abord ! 🔒**
