# Page de capture · Centre Amatera

Quatre fichiers, un seul chemin.

- `index.html` : la page de capture (à ne pas modifier pour l'instant)
- `config.js` : vos réglages (clés Supabase, avis, certifications)
- `supabase.sql` : la table qui reçoit les contacts
- `LISEZMOI.md` : ce guide

## Mise en ligne en 4 étapes

**1. Supabase (10 min)**
1. Créez un projet sur supabase.com (région : Paris ou Frankfurt, pour les données en Europe).
2. Ouvrez *SQL Editor*, collez le contenu de `supabase.sql`, cliquez sur *Run*.
3. Ouvrez *Project Settings > API*. Copiez l'URL du projet et la clé *anon public*.
4. Collez-les dans `config.js`. N'utilisez jamais la clé *service_role* ici.

**2. Vos preuves**
Dans `config.js`, renseignez la note et le nombre d'avis, et vos certifications. Ne mettez que des chiffres réels. Si vous laissez vide, rien ne s'affiche.

**3. Vercel (5 min)**
1. Placez les fichiers dans un dossier, puis déposez-le sur vercel.com/new (ou avec la commande `vercel`).
2. Ajoutez votre nom de domaine dans *Settings > Domains*.

**4. Test**
Remplissez le formulaire avec votre propre numéro. Vérifiez que la ligne apparaît dans *Table Editor > leads*.

## Ce qui reste à créer avant de lancer les pubs

- `video.html` : la page de vente (étape 2). C'est la page où le formulaire envoie la personne. Tant qu'elle n'existe pas, l'envoi mène à une erreur 404.
- `confidentialite.html` et `mentions-legales.html` : liés dans le pied de page. Ils sont obligatoires (RGPD, SMS). Faites-les relire, je ne suis pas juriste.

## Suivi des pubs

Ajoutez `?utm_source=meta` au lien de la pub Meta et `?utm_source=google` à celui de Google Ads. La source est enregistrée avec chaque contact.
Si vous installez le pixel Meta, l'évènement `Lead` part tout seul à l'envoi du formulaire.
