# Traducteur QSO One — Manuel d'utilisation

Le Traducteur QSO One traduit en direct, à la voix, vos QSO radioamateur passés avec le logiciel **QSO One** (DMR, EchoLink, AllStarLink…).

- **En réception (RX)** : il écoute le correspondant, affiche ce qu'il a dit et sa traduction, puis vous la lit à voix haute.
- **En émission (TX)** : vous parlez dans votre langue, il traduit, passe QSO One en émission et envoie la traduction à voix haute.

Vous pouvez aussi taper une phrase au clavier : elle est corrigée, traduite et émise.

> La traduction est automatique et peut se tromper, surtout sur les indicatifs et les noms propres. Vérifiez toujours ce qui s'affiche. Vous restez responsable de tout ce qui est émis depuis votre station.

---

## 1. Ce qu'il vous faut

| Élément | Détail |
|---|---|
| Un PC sous Windows 10 ou 11 | Avec une connexion Internet. |
| Le logiciel **QSO One** | Installé et fonctionnel. |
| **Deux câbles audio virtuels** | Par exemple **VB-Audio Virtual Cable A et B** (vb-audio.com). Ils relient le traducteur à QSO One : l'un dans chaque sens. |
| Un micro et un casque | Ceux que vous utilisez déjà. |
| **Une clé API** | **Groq** (gratuite) et/ou **Gemini** (payante). Voir la section 3. |

---

## 2. Installation

1. Créez un dossier à vous, par exemple `Documents\Traducteur QSO One`.
2. Copiez-y `Traducteur QSO One.exe`.
3. Double-cliquez dessus.

Au premier lancement, Windows peut afficher **« Windows a protégé votre ordinateur »**, car le programme n'est pas signé numériquement. Cliquez sur **Informations complémentaires**, puis **Exécuter quand même**. Certains antivirus se méfient aussi des programmes créés avec PyInstaller : c'est une fausse alerte courante.

Un raccourci avec le logo est créé sur le Bureau au premier lancement. Le bouton **Raccourci Bureau** des réglages permet de le recréer.

Le programme range tous ses fichiers **dans le même dossier que l'exe** (voir la section 10). Choisissez donc un dossier où vous avez le droit d'écrire, pas `C:\Program Files`.

---

## 3. Obtenir et enregistrer une clé API

Le traducteur utilise un service d'intelligence artificielle en ligne pour comprendre et traduire. Il lui faut au moins une clé.

### Groq (gratuit)

1. Allez sur **console.groq.com** et créez un compte avec votre adresse e-mail. Aucune carte bancaire n'est demandée.
2. Dans **API Keys**, cliquez sur **Create API Key** et copiez la clé (elle commence par `gsk_`).
3. Dans le traducteur, ouvrez les **▼ Réglages**, collez la clé dans **Clé Groq**, puis cliquez sur **Enregistrer**.
4. Vérifiez que **Moteur** est bien sur **Groq (gratuit)**.

L'offre gratuite a des **quotas** (nombre de requêtes par minute et par jour). Quand un modèle atteint son quota, le traducteur passe automatiquement au modèle Groq suivant.

### Gemini (payant, facultatif)

1. Allez sur **aistudio.google.com** et créez une clé API (**Get API key**). Il faut activer la facturation sur votre compte Google.
2. Collez-la dans **Clé Gemini**, puis cliquez sur **Enregistrer**.
3. Choisissez **Gemini** dans **Moteur** si vous voulez qu'il soit utilisé en premier.

Une estimation de la dépense Gemini de la session s'affiche dans la fenêtre. Si votre crédit est épuisé, un message vous invite à le recharger, et Groq prend le relais.

### Avec les deux clés

Le moteur choisi est utilisé en premier, et l'autre prend le relais automatiquement en cas de panne, de quota atteint ou de lenteur.

> **Ne partagez jamais vos clés.** Elles sont enregistrées dans `groq_key.txt` et `gemini_key.txt`, à côté du programme. Ne donnez pas ces fichiers et ne les publiez pas.

---

## 4. Branchements audio

Le principe : QSO One « parle » dans le câble A, que le traducteur écoute ; le traducteur « parle » dans le câble B, que QSO One utilise comme micro.

| Où | Réglage | À choisir |
|---|---|---|
| **QSO One** | Sortie audio (haut-parleur) | **CABLE-A Input** |
| **QSO One** | Entrée audio (micro) | **CABLE-B Output** |
| Traducteur | **RX in** | **CABLE-A Output** |
| Traducteur | **Casque** | Votre casque ou vos haut-parleurs |
| Traducteur | **Micro** | Votre vrai micro |
| Traducteur | **TX out** | **CABLE-B Input** |

Les réglages du traducteur se trouvent dans la zone **▼ Réglages**. Les périphériques sont mémorisés par leur nom : pas besoin de les refaire si Windows change leur numéro.

**Entendre aussi la voix d'origine du correspondant (facultatif)** : dans Windows, ouvrez les paramètres de son → Plus de paramètres de son → onglet Enregistrement → **CABLE-A Output** → Propriétés → onglet **Écouter** → cochez **Écouter ce périphérique** et choisissez votre casque.

---

## 5. Premiers réglages

En haut de la fenêtre :

| Réglage | Rôle |
|---|---|
| **Moi** | Votre langue : celle dans laquelle vous parlez et entendez les traductions. |
| **Lui** | La langue attendue du correspondant. Si le correspondant parle une autre langue, elle est détectée et traduite quand même (le code de la langue réellement parlée s'affiche). |
| **<->** | Inverse les deux langues. |
| **Parler** | La touche à **maintenir enfoncée** pendant que vous parlez (par défaut **Ctrl gauche**). |
| **PTT** + touche | Si la case est cochée, le traducteur appuie lui-même sur la touche PTT de QSO One (par défaut **Espace**) pendant qu'il émet la traduction. Mettez la même touche que dans QSO One. |
| **Focus QSO One** | Met QSO One au premier plan avant d'appuyer sur le PTT, pour que la touche lui arrive bien. Recommandé. |
| **Max(s)** | Durée maximale d'un passage en émission, en secondes. |

Dans **▼ Réglages** :

| Réglage | Rôle |
|---|---|
| **Mon indicatif** | Votre indicatif. Indispensable : il permet de savoir quand c'est vous qui parlez et de ne jamais l'inventer à la place d'un autre. |
| **Nouveau QSO** | Oublie les indicatifs du QSO précédent. À utiliser quand vous changez de correspondant. |
| **Modèle** | Le modèle Gemini (`gemini-3.5-flash` par défaut, plus fiable ; `flash-lite` plus rapide). |
| **Indicatifs OTAN (TX)** | À l'émission, les indicatifs sont épelés en alphabet OTAN (F4ABC → Foxtrot 4 Alpha Bravo Charlie). |
| **Journal fichier** | Enregistre le QSO dans un fichier texte (voir la section 10). |

---

## 6. Recevoir (RX)

1. Cochez **RX Auto** : le traducteur écoute en permanence le câble A.
2. Cochez **Voix RX** pour entendre les traductions à voix haute (sinon, elles s'affichent seulement).

À chaque passage du correspondant, la zone **RÉCEPTION (RX)** affiche :
- l'**indicatif de la station qui parle**, en vert (« ? » tant qu'il n'est pas connu) ;
- ce qui a été dit, dans la langue d'origine, en gris ;
- la **traduction**, en bleu.

Réglages utiles :

| Réglage | Rôle |
|---|---|
| **Jauge RX** (verte) | Le niveau du son reçu. Elle doit bouger quand le correspondant parle. |
| **Seuil** | Le niveau au-dessus duquel le son est considéré comme de la parole. Si des bruits sont traduits, augmentez-le ; si des phrases sont ignorées, baissez-le. |
| **Fin phrase** | Le silence (en secondes) qui marque la fin d'une phrase. Plus court = plus réactif, mais une phrase avec une pause risque d'être coupée en deux. |
| **Écouter RX** | Écoute une seule phrase, quand RX Auto est décoché. |
| **Stop voix (Échap)** | Coupe la voix en cours de lecture. |
| **Effacer** | Vide la zone RX (le fichier journal n'est pas touché). |

`[?]` dans une traduction signale un passage incompris : le traducteur préfère l'indiquer plutôt que d'inventer.

---

## 7. Émettre (TX)

### À la voix

1. **Maintenez** la touche **Parler** (Ctrl gauche par défaut) et parlez dans votre langue. La jauge TX (rouge) bouge.
2. **Relâchez** la touche à la fin de votre phrase.
3. Le traducteur traduit, appuie sur le PTT de QSO One, émet la traduction à voix haute, puis relâche le PTT.

La zone **ÉMISSION (TX)** affiche ce que vous avez dit et ce qui a été émis. Cochez **Retour TX** pour entendre aussi dans votre casque la voix émise.

### Au clavier

1. Tapez votre phrase dans le champ **Texte**.
2. Appuyez sur **Entrée** (ou cliquez sur **Émettre**) : elle est corrigée, traduite et émise.

- **Corriger** (ou **Ctrl+Entrée**) corrige le texte dans le champ **sans émettre**, pour vous laisser relire.
- **Correction auto** : corrige l'orthographe et la grammaire avant de traduire.
- Les **indicatifs que vous tapez font foi** : ils sont émis exactement comme vous les avez écrits.

C'est pratique pour un indicatif difficile, un nom propre, ou quand votre micro est bruité.

---

## 8. Le bouton STOP

Le bouton rouge **■ STOP** arrête **tout instantanément** : l'écoute, les traductions en cours, la voix et l'émission (le PTT est relâché). Cliquez sur **REPRENDRE** pour revenir comme avant.

Le traducteur s'arrête aussi automatiquement quand vous fermez QSO One.

---

## 9. Les indicatifs

Le traducteur fait très attention aux indicatifs :
- un indicatif épelé en alphabet OTAN est regroupé (« Foxtrot 4 Alpha Bravo Charlie » → F4ABC), même avec les déformations courantes à la radio (« Ico » pour Echo, « Uiskey » pour Whiskey…) ;
- un indicatif mal reconnu d'une lettre est corrigé vers un indicatif déjà entendu dans le QSO ;
- **ordre de confiance** : l'indicatif que **vous avez tapé** passe avant celui que le correspondant **épelle**, qui passe avant celui seulement **entendu**.

Couleurs : le correspondant en **vert**, vous en **rouge**.

Pensez à cliquer sur **Nouveau QSO** quand vous changez de correspondant.

---

## 10. Les fichiers à côté du programme

| Fichier | Contenu |
|---|---|
| `groq_key.txt`, `gemini_key.txt` | Vos clés API. **Ne les partagez jamais.** |
| `traducteur_config.json` | Vos réglages (langues, périphériques, touches, indicatif…). |
| `journal_QSO_AAAA-MM-JJ.txt` | Le journal du jour : chaque passage RX et TX avec l'heure, l'original, la traduction et les durées de traitement. |
| `traducteur_erreur.log` | Le détail des erreurs, utile en cas de problème. |

Pour repartir de zéro, fermez le programme et supprimez `traducteur_config.json`.

---

## 11. Dépannage

| Problème | À vérifier |
|---|---|
| « AUCUNE CLÉ » | Enregistrez une clé Groq ou Gemini (section 3). |
| Rien ne se passe en RX | **RX Auto** coché ? **RX in** = CABLE-A Output ? La sortie de QSO One = CABLE-A Input ? La jauge RX bouge-t-elle ? Sinon, baissez le **Seuil**. |
| Des bruits sont traduits | Augmentez le **Seuil**. |
| Les phrases sont coupées en deux | Augmentez **Fin phrase** (par exemple 1,2 s). |
| QSO One ne passe pas en émission | La touche **PTT** du traducteur est-elle la même que dans QSO One ? **Focus QSO One** est-il coché ? |
| Le correspondant ne vous entend pas | **TX out** = CABLE-B Input ? Le micro de QSO One = CABLE-B Output ? |
| « SECOURS, à vérifier » | Gemini et Groq étaient indisponibles : la traduction vient d'un service de secours, moins fiable. Relisez-la. |
| Traduction lente | Essayez le moteur **Groq**, ou le modèle `flash-lite` pour Gemini. Le fichier journal indique la durée de chaque étape. |
| Autre problème | Regardez la dernière ligne de la fenêtre (barre d'état) et le fichier `traducteur_erreur.log`. |

---

## 12. Bon usage

- La traduction automatique peut se tromper : en cas de doute, faites répéter ou épelez.
- Identifiez-vous selon les règles de votre licence. Vous restez responsable de ce qui est émis.
- Les journaux contiennent les indicatifs et prénoms de vos correspondants : ne les publiez pas sans leur accord.

73 et bons QSO !
