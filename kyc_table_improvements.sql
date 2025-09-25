-- Table KYC améliorée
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

-- Index pour améliorer les performances
CREATE INDEX idx_kyc_utilisateur ON kyc(id_utilisateur);
CREATE INDEX idx_kyc_statut ON kyc(statut);
CREATE INDEX idx_kyc_date_soumission ON kyc(date_soumission);

-- Trigger pour mettre à jour la date de modification
CREATE OR REPLACE FUNCTION update_kyc_modification_date()
RETURNS TRIGGER AS $$
BEGIN
    NEW.date_modification = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_kyc_modification_date
    BEFORE UPDATE ON kyc
    FOR EACH ROW
    EXECUTE FUNCTION update_kyc_modification_date();

-- Fonction pour mettre à jour le statut KYC de l'utilisateur
CREATE OR REPLACE FUNCTION update_user_kyc_status()
RETURNS TRIGGER AS $$
BEGIN
    -- Mettre à jour le statut KYC de l'utilisateur
    UPDATE utilisateur 
    SET kyc_status = CASE 
        WHEN NEW.statut = 'submitted' THEN 'pending'
        WHEN NEW.statut = 'in_review' THEN 'pending'
        WHEN NEW.statut = 'approved' THEN 'approved'
        WHEN NEW.statut = 'rejected' THEN 'rejected'
        ELSE 'pending'
    END,
    date_modification = NOW()
    WHERE id_utilisateur = NEW.id_utilisateur;
    
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Trigger pour synchroniser le statut KYC
CREATE TRIGGER trigger_update_user_kyc_status
    AFTER INSERT OR UPDATE ON kyc
    FOR EACH ROW
    EXECUTE FUNCTION update_user_kyc_status(); 