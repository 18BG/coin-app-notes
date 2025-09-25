-- =====================================================
-- SCHEMA MSWAP - Base de données Supabase
-- =====================================================

-- Extension pour UUID
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- =====================================================
-- TABLE: administrateur
-- =====================================================
CREATE TABLE administrateur (
    id_admin UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    nom TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    mot_de_passe TEXT NOT NULL,
    role TEXT NOT NULL CHECK (role IN ('super_admin', 'kyc_validator', 'wallet_manager')),
    date_creation TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    date_modification TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- =====================================================
-- TABLE: utilisateur
-- =====================================================
CREATE TABLE utilisateur (
    id_utilisateur UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    nom TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    numero_telephone TEXT UNIQUE NOT NULL,
    mot_de_passe TEXT NOT NULL,
    adresse_wallet_externe TEXT,
    kyc_status TEXT DEFAULT 'pending' CHECK (kyc_status IN ('pending', 'approved', 'rejected', 'not_inited', 'inited', 'submitted')),
    date_inscription TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    date_modification TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- =====================================================
-- TABLE: cryptomonnaie
-- =====================================================
CREATE TABLE cryptomonnaie (
    id_crypto UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    nom TEXT NOT NULL,
    symbole TEXT UNIQUE NOT NULL,
    prix_cfa DECIMAL(18, 8) NOT NULL,
    est_stockee_interne BOOLEAN DEFAULT false,
    reseau TEXT NOT NULL, -- 'TRX', 'BTC', 'ETH', etc.
    adresse_contract TEXT, -- Pour les tokens ERC20, TRC20, etc.
    date_creation TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    date_modification TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- =====================================================
-- TABLE: wallet_interne
-- =====================================================
CREATE TABLE wallet_interne (
    id_wallet UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    id_crypto UUID NOT NULL REFERENCES cryptomonnaie(id_crypto),
    solde DECIMAL(18, 8) DEFAULT 0,
    adresse_wallet TEXT NOT NULL,
    id_admin_gestionnaire UUID REFERENCES administrateur(id_admin),
    date_creation TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    date_modification TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- =====================================================
-- TABLE: kyc
-- =====================================================

-- KYC table
CREATE TABLE kyc (
    id_kyc UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    id_admin_validateur UUID REFERENCES administrateur(id_admin),
    id_utilisateur UUID UNIQUE NOT NULL REFERENCES utilisateur(id_utilisateur),

    -- Informations personnelles
    nom_complet TEXT NOT NULL,
    date_naissance DATE NOT NULL,
    sexe TEXT NOT NULL CHECK (sexe IN ('M', 'F')),
    pays TEXT NOT NULL,

    -- Documents
    type_document TEXT NOT NULL CHECK (type_document IN ('CNI', 'PASSPORT', 'DRIVER_LICENSE')),
    pays_delivrance TEXT NOT NULL,
    document_recto TEXT NOT NULL,
    document_verso TEXT NOT NULL,

    -- Selfie
    selfie_images TEXT[],

    -- Statut et validation
    statut TEXT DEFAULT 'submitted' CHECK (statut IN ('submitted', 'in_review', 'approved', 'rejected')),
    raison_rejet TEXT,

    -- Dates
    date_soumission TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    date_validation TIMESTAMP WITH TIME ZONE,
    date_modification TIMESTAMP WITH TIME ZONE DEFAULT NOW(),

    -- Commentaires
    commentaire_admin TEXT,

    -- Métadonnées
    version_document TEXT,
    score_confiance DECIMAL(3,2),

    -- Index et contraintes
    CONSTRAINT fk_utilisateur FOREIGN KEY (id_utilisateur) REFERENCES utilisateur(id_utilisateur) ON DELETE CASCADE
);
-- =====================================================
-- TABLE: transaction
-- =====================================================
CREATE TABLE transaction (
    id_transaction UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    id_utilisateur UUID NOT NULL REFERENCES utilisateur(id_utilisateur),
    type TEXT NOT NULL CHECK (type IN ('buy', 'sell')),
    cryptomonnaie TEXT NOT NULL, -- Nom affiché
    id_crypto UUID NOT NULL REFERENCES cryptomonnaie(id_crypto),
    montant_crypto DECIMAL(18, 8) NOT NULL,
    montant_cfa DECIMAL(18, 8) NOT NULL,
    adresse_wallet_externe TEXT NOT NULL,
    id_wallet_interne UUID REFERENCES wallet_interne(id_wallet),
    mode_paiement TEXT CHECK (mode_paiement IN ('orange_money', 'moov_money', 'mtn_money', 'wave')),
    statut TEXT DEFAULT 'pending' CHECK (statut IN ('pending', 'processing', 'completed', 'failed', 'cancelled')),
    date_transaction TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    code_paiement TEXT UNIQUE, -- Code unique pour identifier le paiement
    source_crypto TEXT, -- Adresse source pour les ventes
    id_admin_validateur UUID REFERENCES administrateur(id_admin),
    frais DECIMAL(18, 8) DEFAULT 0,
    commission DECIMAL(18, 8) DEFAULT 0,
    statut_validation TEXT DEFAULT 'pending' CHECK (statut_validation IN ('pending', 'validated', 'rejected')),
    adresse_depot_temporaire TEXT, -- Adresse temporaire pour les ventes
    date_expiration_adresse TIMESTAMP WITH TIME ZONE, -- Expiration de l'adresse temporaire
    date_modification TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- =====================================================
-- TABLE: paiement
-- =====================================================
CREATE TABLE paiement (
    id_paiement UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    id_transaction UUID UNIQUE NOT NULL REFERENCES transaction(id_transaction),
    mode_paiement TEXT NOT NULL CHECK (mode_paiement IN ('orange_money', 'moov_money', 'mtn_money', 'wave')),
    montant_cfa DECIMAL(18, 8) NOT NULL,
    code_paiement TEXT UNIQUE NOT NULL,
    statut_paiement TEXT DEFAULT 'pending' CHECK (statut_paiement IN ('pending', 'completed', 'failed', 'expired')),
    date_paiement TIMESTAMP WITH TIME ZONE,
    tentative INTEGER DEFAULT 0,
    paiement_partiel BOOLEAN DEFAULT false,
    montant_paye DECIMAL(18, 8) DEFAULT 0,
    numero_telephone TEXT, -- Numéro utilisé pour le paiement
    reference_api TEXT, -- Référence retournée par l'API de paiement
    date_creation TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    date_modification TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- =====================================================
-- INDEXES pour les performances
-- =====================================================
CREATE INDEX idx_utilisateur_email ON utilisateur(email);
CREATE INDEX idx_utilisateur_telephone ON utilisateur(numero_telephone);
CREATE INDEX idx_transaction_utilisateur ON transaction(id_utilisateur);
CREATE INDEX idx_transaction_statut ON transaction(statut);
CREATE INDEX idx_transaction_date ON transaction(date_transaction);
CREATE INDEX idx_paiement_code ON paiement(code_paiement);
CREATE INDEX idx_paiement_statut ON paiement(statut_paiement);
CREATE INDEX idx_kyc_utilisateur ON kyc(id_utilisateur);
CREATE INDEX idx_kyc_statut ON kyc(statut);

-- =====================================================
-- TRIGGERS pour les dates de modification
-- =====================================================
CREATE OR REPLACE FUNCTION update_modified_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.date_modification = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

CREATE TRIGGER update_administrateur_modification BEFORE UPDATE ON administrateur FOR EACH ROW EXECUTE FUNCTION update_modified_column();
CREATE TRIGGER update_utilisateur_modification BEFORE UPDATE ON utilisateur FOR EACH ROW EXECUTE FUNCTION update_modified_column();
CREATE TRIGGER update_cryptomonnaie_modification BEFORE UPDATE ON cryptomonnaie FOR EACH ROW EXECUTE FUNCTION update_modified_column();
CREATE TRIGGER update_wallet_interne_modification BEFORE UPDATE ON wallet_interne FOR EACH ROW EXECUTE FUNCTION update_modified_column();
CREATE TRIGGER update_transaction_modification BEFORE UPDATE ON transaction FOR EACH ROW EXECUTE FUNCTION update_modified_column();
CREATE TRIGGER update_paiement_modification BEFORE UPDATE ON paiement FOR EACH ROW EXECUTE FUNCTION update_modified_column();

-- =====================================================
-- DONNÉES INITIALES
-- =====================================================

-- Insertion d'un administrateur super_admin
INSERT INTO administrateur (nom, email, mot_de_passe, role) 
VALUES ('Admin MSWAP', 'admin@mswap.com', '$2a$10$your_hashed_password_here', 'super_admin');

-- Insertion des cryptomonnaies supportées
INSERT INTO cryptomonnaie (nom, symbole, prix_cfa, est_stockee_interne, reseau) VALUES
('Bitcoin', 'BTC', 45000000, true, 'BTC'),
('Ethereum', 'ETH', 2800000, true, 'ETH'),
('Tether', 'USDT', 1000, true, 'TRX'),
('Tron', 'TRX', 100, true, 'TRX'),
('Cardano', 'ADA', 800, false, 'ADA');

-- Insertion des wallets internes
INSERT INTO wallet_interne (id_crypto, adresse_wallet, id_admin_gestionnaire) 
SELECT 
    c.id_crypto,
    CASE 
        WHEN c.symbole = 'BTC' THEN 'bc1qxy2kgdygjrsqtzq2n0yrf2493p83kkfjhx0wlh'
        WHEN c.symbole = 'ETH' THEN '0x742d35Cc6634C0532925a3b8D4C9db96C4b4d8b6'
        WHEN c.symbole = 'USDT' THEN 'TQn9Y2khDD95J42FQtQTdwVVRKtC1qNgKf'
        WHEN c.symbole = 'TRX' THEN 'TQn9Y2khDD95J42FQtQTdwVVRKtC1qNgKf'
        ELSE 'adresse_par_defaut'
    END,
    a.id_admin
FROM cryptomonnaie c, administrateur a 
WHERE a.role = 'super_admin' AND c.est_stockee_interne = true; 