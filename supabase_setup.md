# 🗄️ Configuration Supabase - MSWAP

## 📋 Étapes de configuration

### 1. Créer le projet Supabase

1. Va sur [supabase.com](https://supabase.com)
2. Connecte-toi ou crée un compte
3. Clique sur "New Project"
4. Choisis ton organisation
5. Donne un nom au projet : `mswap`
6. Choisis un mot de passe pour la base de données
7. Choisis une région (Europe pour de meilleures performances)
8. Clique sur "Create new project"

### 2. Récupérer les clés API

1. Dans ton projet Supabase, va dans **Settings** > **API**
2. Copie :
   - **Project URL** : `https://your-project-id.supabase.co`
   - **anon public** key : `your-anon-key-here`

### 3. Créer le fichier .env

Crée un fichier `.env` à la racine du projet avec :

```env
# Configuration Supabase
SUPABASE_URL=https://your-project-id.supabase.co
SUPABASE_ANON_KEY=your-anon-key-here

# Configuration API Paiement (Orange Money, etc.)
ORANGE_MONEY_API_KEY=your_orange_money_api_key
ORANGE_MONEY_MERCHANT_ID=your_merchant_id
WAVE_API_KEY=your_wave_api_key

# Configuration Crypto
TRON_NETWORK_URL=https://api.trongrid.io
ETHEREUM_NETWORK_URL=https://mainnet.infura.io/v3/your_infura_key
BITCOIN_NETWORK_URL=https://blockstream.info/api

# Configuration App
APP_NAME=MSWAP
APP_VERSION=1.0.0
ENVIRONMENT=development
```

### 4. Créer les tables

1. Dans Supabase, va dans **SQL Editor**
2. Copie tout le contenu du fichier `supabase_schema.sql`
3. Clique sur **Run** pour exécuter le script

### 5. Configurer l'authentification

1. Va dans **Authentication** > **Settings**
2. Configure les URLs de redirection :
   - **Site URL** : `http://localhost:3000`
   - **Redirect URLs** :
     - `io.supabase.mswap://login-callback/`
     - `http://localhost:3000/auth/callback`

### 6. Configurer les politiques RLS (Row Level Security)

#### Table `utilisateur`

```sql
-- Les utilisateurs peuvent voir uniquement leur propre profil
CREATE POLICY "Users can view own profile" ON utilisateur
    FOR SELECT USING (auth.uid() = id_utilisateur);

-- Les utilisateurs peuvent modifier uniquement leur propre profil
CREATE POLICY "Users can update own profile" ON utilisateur
    FOR UPDATE USING (auth.uid() = id_utilisateur);
```

#### Table `transaction`

```sql
-- Les utilisateurs peuvent voir uniquement leurs transactions
CREATE POLICY "Users can view own transactions" ON transaction
    FOR SELECT USING (auth.uid() = id_utilisateur);

-- Les utilisateurs peuvent créer leurs transactions
CREATE POLICY "Users can create transactions" ON transaction
    FOR INSERT WITH CHECK (auth.uid() = id_utilisateur);
```

#### Table `paiement`

```sql
-- Les utilisateurs peuvent voir uniquement leurs paiements
CREATE POLICY "Users can view own payments" ON paiement
    FOR SELECT USING (
        id_transaction IN (
            SELECT id_transaction FROM transaction
            WHERE id_utilisateur = auth.uid()
        )
    );
```

#### Table `kyc`

```sql
-- Les utilisateurs peuvent voir uniquement leur KYC
CREATE POLICY "Users can view own KYC" ON kyc
    FOR SELECT USING (auth.uid() = id_utilisateur);

-- Les utilisateurs peuvent créer leur KYC
CREATE POLICY "Users can create KYC" ON kyc
    FOR INSERT WITH CHECK (auth.uid() = id_utilisateur);
```

### 7. Activer RLS sur toutes les tables

```sql
-- Activer RLS sur toutes les tables
ALTER TABLE utilisateur ENABLE ROW LEVEL SECURITY;
ALTER TABLE transaction ENABLE ROW LEVEL SECURITY;
ALTER TABLE paiement ENABLE ROW LEVEL SECURITY;
ALTER TABLE kyc ENABLE ROW LEVEL SECURITY;

-- Les tables admin ne nécessitent pas RLS car elles sont gérées côté serveur
```

### 8. Configurer le stockage (pour les documents KYC)

1. Va dans **Storage**
2. Crée un bucket `kyc-documents`
3. Configure les politiques :

```sql
-- Politique pour les documents KYC
CREATE POLICY "Users can upload KYC documents" ON storage.objects
    FOR INSERT WITH CHECK (
        bucket_id = 'kyc-documents' AND
        auth.uid()::text = (storage.foldername(name))[1]
    );

CREATE POLICY "Users can view own KYC documents" ON storage.objects
    FOR SELECT USING (
        bucket_id = 'kyc-documents' AND
        auth.uid()::text = (storage.foldername(name))[1]
    );
```

### 9. Tester la configuration

1. Lance l'app Flutter
2. Essaie de créer un compte
3. Vérifie que les données sont bien créées dans Supabase

## 🔧 Variables d'environnement pour le backend

Quand tu créeras le backend, tu auras besoin de :

```env
# Supabase
SUPABASE_URL=https://your-project-id.supabase.co
SUPABASE_SERVICE_ROLE_KEY=your-service-role-key

# HD Wallet (Backend uniquement)
MASTER_SEED_PHRASE=your_seed_phrase_here
HD_WALLET_DERIVATION_INDEX=0

# APIs de paiement
ORANGE_MONEY_API_KEY=your_key
ORANGE_MONEY_MERCHANT_ID=your_id
WAVE_API_KEY=your_key

# APIs Blockchain
TRONGRID_API_KEY=your_key
INFURA_API_KEY=your_key
```

## 🚨 Sécurité

- **Ne jamais** mettre de seed phrases dans l'app Flutter
- **Toujours** utiliser le service role key côté backend
- **Sécuriser** les clés API avec des variables d'environnement
- **Utiliser** HTTPS en production
- **Backup** régulier de la base de données

## 📞 Support

Si tu as des problèmes :

1. Vérifie les logs dans Supabase
2. Teste les requêtes dans l'éditeur SQL
3. Vérifie les politiques RLS
4. Consulte la documentation Supabase
