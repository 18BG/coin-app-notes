# Templates d'Email Supabase - MSWAP

## 1. Template de Confirmation d'Inscription (HTML)

```html
<!DOCTYPE html>
<html>
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Confirmez votre compte MSWAP</title>
    <style>
      body {
        font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
        margin: 0;
        padding: 0;
        background-color: #f5f5f5;
      }
      .container {
        max-width: 600px;
        margin: 0 auto;
        background-color: #ffffff;
        border-radius: 12px;
        overflow: hidden;
        box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
      }
      .header {
        background: linear-gradient(135deg, #1e3a8a 0%, #3b82f6 100%);
        padding: 40px 30px;
        text-align: center;
      }
      .logo {
        width: 80px;
        height: 80px;
        background-color: rgba(255, 255, 255, 0.2);
        border-radius: 20px;
        margin: 0 auto 20px;
        display: flex;
        align-items: center;
        justify-content: center;
      }
      .logo-icon {
        color: white;
        font-size: 40px;
      }
      .header h1 {
        color: white;
        margin: 0;
        font-size: 28px;
        font-weight: bold;
      }
      .header p {
        color: rgba(255, 255, 255, 0.9);
        margin: 10px 0 0 0;
        font-size: 16px;
      }
      .content {
        padding: 40px 30px;
        text-align: center;
      }
      .welcome-text {
        font-size: 18px;
        color: #333;
        margin-bottom: 20px;
        line-height: 1.6;
      }
      .description {
        font-size: 16px;
        color: #666;
        margin-bottom: 30px;
        line-height: 1.5;
      }
      .confirm-button {
        display: inline-block;
        background: linear-gradient(135deg, #1e3a8a 0%, #3b82f6 100%);
        color: white;
        text-decoration: none;
        padding: 16px 32px;
        border-radius: 12px;
        font-size: 16px;
        font-weight: 600;
        margin: 20px 0;
        transition: transform 0.2s ease;
      }
      .confirm-button:hover {
        transform: translateY(-2px);
      }
      .security-note {
        background-color: #f8f9fa;
        border-left: 4px solid #1e3a8a;
        padding: 20px;
        margin: 30px 0;
        text-align: left;
      }
      .security-note h3 {
        color: #1e3a8a;
        margin: 0 0 10px 0;
        font-size: 16px;
      }
      .security-note p {
        color: #666;
        margin: 0;
        font-size: 14px;
        line-height: 1.4;
      }
      .footer {
        background-color: #f8f9fa;
        padding: 30px;
        text-align: center;
        border-top: 1px solid #e9ecef;
      }
      .footer p {
        color: #666;
        font-size: 14px;
        margin: 5px 0;
      }
      .social-links {
        margin-top: 20px;
      }
      .social-links a {
        color: #1e3a8a;
        text-decoration: none;
        margin: 0 10px;
        font-weight: 500;
      }
      .unsubscribe {
        margin-top: 20px;
        padding-top: 20px;
        border-top: 1px solid #e9ecef;
      }
      .unsubscribe a {
        color: #999;
        text-decoration: none;
        font-size: 12px;
      }
    </style>
  </head>
  <body>
    <div class="container">
      <div class="header">
        <div class="logo">
          <span class="logo-icon">💱</span>
        </div>
        <h1>MSWAP</h1>
        <p>La plateforme d'échange crypto-CFA</p>
      </div>

      <div class="content">
        <h2 class="welcome-text">Bienvenue sur MSWAP ! 🎉</h2>
        <p class="description">
          Merci de vous être inscrit sur MSWAP. Pour commencer à échanger vos
          cryptomonnaies contre du CFA, veuillez confirmer votre adresse email
          en cliquant sur le bouton ci-dessous.
        </p>

        <a href="{{ .ConfirmationURL }}" class="confirm-button">
          Confirmer mon compte
        </a>

        <div class="security-note">
          <h3>🔒 Sécurité</h3>
          <p>
            Ce lien de confirmation est valide pendant 24 heures. Si vous n'avez
            pas créé de compte sur MSWAP, vous pouvez ignorer cet email en toute
            sécurité.
          </p>
        </div>

        <p class="description">
          Une fois confirmé, vous pourrez :<br />
          • Acheter des cryptomonnaies avec du CFA<br />
          • Vendre vos cryptos contre du CFA<br />
          • Suivre vos transactions en temps réel<br />
          • Bénéficier de notre support 24/7
        </p>
      </div>

      <div class="footer">
        <p><strong>MSWAP</strong> - Votre partenaire crypto en Afrique</p>
        <p>Échangez en toute sécurité et simplicité</p>

        <div class="social-links">
          <a href="#">Support</a> | <a href="#">Conditions d'utilisation</a> |
          <a href="#">Politique de confidentialité</a>
        </div>

        <div class="unsubscribe">
          <a href="{{ .SiteURL }}/unsubscribe">Se désabonner</a>
        </div>
      </div>
    </div>
  </body>
</html>
```

## 2. Template de Confirmation d'Inscription (Texte)

```
Bienvenue sur MSWAP ! 🎉

Merci de vous être inscrit sur MSWAP, la plateforme d'échange crypto-CFA.

Pour confirmer votre compte et commencer à échanger, cliquez sur ce lien :
{{ .ConfirmationURL }}

Ce lien est valide pendant 24 heures.

🔒 Sécurité : Si vous n'avez pas créé de compte sur MSWAP, vous pouvez ignorer cet email.

Une fois confirmé, vous pourrez :
• Acheter des cryptomonnaies avec du CFA
• Vendre vos cryptos contre du CFA
• Suivre vos transactions en temps réel
• Bénéficier de notre support 24/7

MSWAP - Votre partenaire crypto en Afrique
Échangez en toute sécurité et simplicité

Support : support@mswap.com
Conditions d'utilisation : https://mswap.com/terms
Politique de confidentialité : https://mswap.com/privacy

Se désabonner : {{ .SiteURL }}/unsubscribe
```

## 3. Configuration dans Supabase

### Étapes à suivre :

1. **Dashboard Supabase** → Authentication → Email Templates
2. **Sélectionner** "Confirm signup"
3. **Personnaliser** :
   - **Subject** : "Confirmez votre compte MSWAP 🎉"
   - **HTML Content** : Copier le template HTML ci-dessus
   - **Text Content** : Copier le template texte ci-dessus

### Variables disponibles :

- `{{ .ConfirmationURL }}` : Lien de confirmation
- `{{ .SiteURL }}` : URL de ton site
- `{{ .Email }}` : Email de l'utilisateur

## 4. Ce qui se passe après confirmation

### Flux automatique :

1. **L'utilisateur clique** sur le lien de confirmation
2. **Supabase confirme** automatiquement l'email
3. **L'utilisateur est redirigé** vers ton app
4. **Le statut KYC** reste "en attente" (à gérer manuellement)
5. **L'utilisateur peut se connecter** mais ne peut pas faire de transactions

### Gestion dans ton app :

- L'utilisateur sera automatiquement connecté
- Redirection vers la page d'accueil
- Affichage d'un message de bienvenue
- Invitation à compléter le KYC pour activer les transactions
