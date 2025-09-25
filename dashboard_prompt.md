Développement d’un Dashboard Administrateur pour la gestion de mon application mobile d'achat et de vente de Cryptomonnaies

## Aperçu du Projet

Nous souhaitons développer un tableau de bord administrateur complet pour notre application de d'achat et de vente de cryptomonnaies. Ce dashboard sera utilisé par les administrateurs pour superviser et gérer les transactions (achats et ventes), les comptes utilisateurs, les processus KYC, les cryptomonnaies, les wallets internes, et pour analyser des métriques clés telles que le nombre de visiteurs quotidiens, le nombre total d’utilisateurs, les volumes de transactions, etc. Le dashboard doit être sécurisé, intuitif, et offrir une vue en temps réel des opérations. Il doit s’intégrer avec notre base de données Supabase existante et prendre en charge l’intégration d’API de des endpind de notre backend pour les paiement pour la gestion des transactions financières.

## Fonctionnalités Clés

### 1. Gestion des Transactions

- Afficher et filtrer les transactions par statut (`pending`, `processing`, `completed`, `failed`, `cancelled`), type (`buy`, `sell`), date, utilisateur, etc.
- Permettre aux administrateurs de valider ou rejeter les transactions avec un statut de validation (`pending`, `validated`, `rejected`).
- Afficher les détails des transactions : informations de l’utilisateur, cryptomonnaie, montants (en crypto et CFA), frais, commissions, adresse wallet externe, statut de paiement, etc.
- Gérer les statuts de paiement et intégrer l’API Orange Money pour suivre et traiter les paiements.

### 2. Gestion des Comptes Utilisateurs

- Afficher et rechercher les profils utilisateurs (par nom, email, numéro de téléphone, statut KYC, etc.).
- Gérer les statuts KYC (`pending`, `approved`, `rejected`, etc.).
- Suivre l’activité des utilisateurs : historique des transactions, soldes des wallets externes, date d’inscription.

### 3. Gestion des KYC

- Examiner et valider les soumissions KYC (documents d’identité, selfies).
- Afficher les détails des KYC : nom complet, type de document, statut, date de soumission, raison de rejet (si applicable).
- Approuver ou rejeter les KYC avec commentaires administrateur.
- Suivre l’historique des validations et les administrateurs responsables.

### 4. Gestion des Cryptomonnaies

- Afficher et mettre à jour les détails des cryptomonnaies : nom, symbole, prix en CFA, réseau, stockage interne (`est_stockee_interne`).
- Gérer les wallets internes : soldes, adresses, association avec les cryptomonnaies.

### 5. Analytics et Rapports

- Afficher des métriques clés : visiteurs quotidiens, nombre total d’utilisateurs, volume total des transactions (global et par utilisateur), quantités achetées/vendues.
- Générer des rapports personnalisables (par période, type de transaction, utilisateur, etc.).
- Fournir des visualisations graphiques (graphiques en barres, courbes de tendance) pour analyser les données.

### 6. Gestion des Administrateurs

- Gérer les comptes administrateurs : nom, email, rôle (`super_admin`, `kyc_validator`, `wallet_manager`).
- Implémenter un contrôle d’accès basé sur les rôles pour limiter les permissions.

### 7. Intégration des Paiements

- Surveiller les statuts des paiements (`pending`, `completed`, `failed`, `expired`) via l’API Orange Money.
- Gérer les tentatives de paiement, les paiements partiels, et les références API.

## Exigences Techniques

- **Frontend** : Utiliser React ou Angular pour une interface moderne et réactive.
- **Backend** : Intégrer avec Supabase pour la gestion de la base de données et l’authentification.
- **API Paiement** : Intégrer l’API Orange Money pour le traitement des paiements (un backend spécifique sera développé ultérieurement, mais le dashboard doit être prêt à s’y connecter).
- **Sécurité** : Chiffrement des données, authentification sécurisée, contrôle d’accès basé sur les rôles.
- **Scalabilité** : Concevoir le système pour supporter une croissance des utilisateurs et des transactions.
- **Schéma Supabase** : Utiliser les tables existantes : `administrateur`, `utilisateur`, `cryptomonnaie`, `wallet_interne`, `kyc`, `transaction`, `paiement`.

## Considérations de Design

- Interface intuitive avec navigation fluide entre les sections.
- Mises à jour en temps réel et notifications pour les événements critiques (nouvelles transactions, soumissions KYC).
- Page d’accueil avec résumé des métriques clés et activités récentes.
- Listes filtrables et recherchables pour les transactions, utilisateurs, et KYC.
- Sections dédiées pour la revue des KYC et la gestion des cryptomonnaies.
- Visualisations claires pour les analytics.

## Fonctionnalités Supplémentaires

- **Notifications** : Alertes en temps réel pour les administrateurs (nouvelles transactions, KYC soumis, problèmes de paiement).
- **Journaux d’audit** : Suivi des actions des administrateurs pour la conformité.
- **Support multilingue** : Options de langue pour les utilisateurs de différentes régions.
- **Rapports personnalisés** : Permettre aux administrateurs de définir leurs propres critères de rapports.

## Inspiration

- Étudier des plateformes comme Izichanges et Rasureexchange pour s’inspirer de leurs fonctionnalités et interfaces.

## Livrables

- Dashboard administrateur fonctionnel avec toutes les fonctionnalités mentionnées.
- Intégration complète avec Supabase et compatibilité avec l’API Orange Money.
- Documentation pour l’installation, l’utilisation, et la maintenance.

## Notes Additionnelles

- Respecter les régulations KYC/AML.
- Prioriser la sécurité des données et des transactions.
- Prévoir un support continu et des options de maintenance. les donner kuc sont sotorage supabase et sont pas public , acessible apres authentification. Depuis flutter voila comment je upload les fichier de kyc : import 'dart:io';
  import 'dart:typed_data';
  import 'dart:convert';
  import 'package:supabase_flutter/supabase_flutter.dart';
  import 'package:uuid/uuid.dart';
  import 'kyc_image_service.dart';

class KYCStorageService {
static const \_uuid = Uuid();
static final SupabaseClient \_client = Supabase.instance.client;

// Uploader une image KYC
static Future<String?> uploadKYCImage(
File imageFile,
String userId,
String imageType,
) async {
try {
// Vérifier que l'utilisateur est authentifié
final currentUser = \_client.auth.currentUser;
if (currentUser == null) {
print('Erreur: Utilisateur non authentifié');
return null;
}

      // Vérifier que l'userId correspond à l'utilisateur connecté
      if (currentUser.id != userId) {
        print('Erreur: userId ne correspond pas à l\'utilisateur connecté');
        return null;
      }

      // Lire l'image
      final Uint8List bytes = await imageFile.readAsBytes();

      // Générer un nom de fichier unique
      final String fileName = 'kyc_${imageType}_${_uuid.v4()}.jpg';
      final String filePath = 'private/$userId/kyc/$fileName';

      // Déterminer le bucket selon le type d'image
      String bucketName;
      if (imageType.startsWith('document_')) {
        bucketName = 'kyc-documents';
      } else if (imageType.startsWith('selfie_')) {
        bucketName = 'kyc-selfies';
      } else {
        bucketName = 'kyc-images'; // bucket par défaut
      }

      print('Tentative d\'upload vers bucket: $bucketName, path: $filePath');

      // Upload vers Supabase Storage
      await _client.storage.from(bucketName).uploadBinary(filePath, bytes);

      // Obtenir l'URL publique
      final String publicUrl = _client.storage
          .from(bucketName)
          .getPublicUrl(filePath);

      print('Upload réussi: $publicUrl');
      return publicUrl;
    } catch (e) {
      print('Erreur upload image: $e');
      print('Détails de l\'erreur: ${e.toString()}');
      return null;
    }

}

// Uploader un bundle d'images KYC
static Future<Map<String, String>> uploadKYCImageBundle({
required String userId,
required File documentFront,
required File documentBack,
required List<File> selfieImages,
}) async {
final Map<String, String> uploadedUrls = {};

    try {
      // Upload document recto
      final String? frontUrl = await uploadKYCImage(
        documentFront,
        userId,
        'document_front',
      );
      if (frontUrl != null) {
        uploadedUrls['document_front'] = frontUrl;
      }

      // Upload document verso
      final String? backUrl = await uploadKYCImage(
        documentBack,
        userId,
        'document_back',
      );
      if (backUrl != null) {
        uploadedUrls['document_back'] = backUrl;
      }

      // Upload selfies
      for (int i = 0; i < selfieImages.length; i++) {
        final String? selfieUrl = await uploadKYCImage(
          selfieImages[i],
          userId,
          'selfie_$i',
        );
        if (selfieUrl != null) {
          uploadedUrls['selfie_$i'] = selfieUrl;
        }
      }

      return uploadedUrls;
    } catch (e) {
      print('Erreur upload bundle: $e');
      return uploadedUrls;
    }

}

// Uploader une vidéo de vivacité
static Future<String?> uploadLivenessVideo(
File videoFile,
String userId,
) async {
try {
// Lire la vidéo
final Uint8List bytes = await videoFile.readAsBytes();

      // Générer un nom de fichier unique
      final String fileName = 'liveness_${_uuid.v4()}.mp4';
      final String filePath = 'private/$userId/kyc/$fileName';

      // Upload vers Supabase Storage
      await _client.storage.from('kyc-videos').uploadBinary(filePath, bytes);

      // Obtenir l'URL publique
      final String publicUrl = _client.storage
          .from('kyc-videos')
          .getPublicUrl(filePath);

      return publicUrl;
    } catch (e) {
      print('Erreur upload vidéo: $e');
      return null;
    }

}

// Créer un enregistrement KYC dans la base de données
static Future<Map<String, dynamic>> createKYCRecord({
required String userId,
required Map<String, String> imageUrls,
required Map<String, dynamic> userData,
String? videoUrl,
}) async {
try {
final kycData = {
'id*utilisateur': userId,
'document_recto': imageUrls['document_front'],
'document_verso': imageUrls['document_back'],
'selfie_images': imageUrls.entries
.where((entry) => entry.key.startsWith('selfie*'))
.map((entry) => entry.value)
.toList(),
'video_vivacite': videoUrl,
'nom_complet': '${userData['nom']} ${userData['prenom']}',
'date_naissance': userData['dateNaissance'],
'sexe': userData['sexe'],
'pays': userData['pays'],
'type_document': userData['typeDocument'],
'pays_delivrance': userData['paysDelivrance'],
'statut': 'submitted',
'date_soumission': DateTime.now().toIso8601String(),
};

      final response = await _client
          .from('kyc')
          .insert(kycData)
          .select()
          .single();

      return response;
    } catch (e) {
      print('Erreur création KYC: $e');
      rethrow;
    }

}

// Mettre à jour le statut KYC d'un utilisateur
static Future<void> updateUserKYCStatus(String userId, String status) async {
try {
await \_client
.from('utilisateur')
.update({'kyc_status': status})
.eq('id_utilisateur', userId);
} catch (e) {
print('Erreur mise à jour statut KYC: $e');
rethrow;
}
}

// Supprimer les fichiers KYC d'un utilisateur
static Future<void> deleteKYCFiles(String userId) async {
try {
// Supprimer les images
final List<FileObject> images = await \_client.storage
.from('kyc-images')
.list(path: 'kyc/$userId/');

      for (final FileObject image in images) {
        await _client.storage.from('kyc-images').remove([
          'kyc/$userId/${image.name}',
        ]);
      }

      // Supprimer les vidéos
      final List<FileObject> videos = await _client.storage
          .from('kyc-videos')
          .list(path: 'kyc/$userId/');

      for (final FileObject video in videos) {
        await _client.storage.from('kyc-videos').remove([
          'kyc/$userId/${video.name}',
        ]);
      }
    } catch (e) {
      print('Erreur suppression fichiers: $e');
    }

}

// Obtenir les URLs des images KYC d'un utilisateur
static Future<Map<String, String>> getKYCImageUrls(String userId) async {
try {
final response = await \_client
.from('kyc')
.select('document_recto, document_verso, selfie_images')
.eq('id_utilisateur', userId)
.single();

      final Map<String, String> urls = {};

      if (response['document_recto'] != null) {
        urls['document_front'] = response['document_recto'];
      }

      if (response['document_verso'] != null) {
        urls['document_back'] = response['document_verso'];
      }

      if (response['selfie_images'] != null) {
        final List<dynamic> selfies = response['selfie_images'];
        for (int i = 0; i < selfies.length; i++) {
          urls['selfie_$i'] = selfies[i];
        }
      }

      return urls;
    } catch (e) {
      print('Erreur récupération URLs: $e');
      return {};
    }

}

// Valider les URLs des images
static Future<bool> validateImageUrls(Map<String, String> urls) async {
try {
for (final String url in urls.values) {
final response = await \_client.storage.from('kyc-images').download(url);

        if (response.isEmpty) {
          return false;
        }
      }
      return true;
    } catch (e) {
      print('Erreur validation URLs: $e');
      return false;
    }

}

// Obtenir les métadonnées d'un fichier
static Future<Map<String, dynamic>> getFileMetadata(String filePath) async {
try {
final response = await \_client.storage
.from('kyc-images')
.list(path: filePath);

      if (response.isNotEmpty) {
        final FileObject file = response.first;
        return {
          'name': file.name,
          'size': file.metadata?['size'],
          'last_accessed': file.metadata?['lastAccessed'],
          'created_at': file.metadata?['createdAt'],
        };
      }

      return {};
    } catch (e) {
      print('Erreur métadonnées fichier: $e');
      return {};
    }

}
}

////

###

concentre toi toujour sur le sidebar, maintenant il est noir , mais les items et les textes aussi, c'est quand je survole les items qu'il deviennent, autremnet dis je vois rien, il faut que je fasse passer le curseur la bas pour observer qu'ils sont la mais sont invisible car ont la meme couleur que le fond
