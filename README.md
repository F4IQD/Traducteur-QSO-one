# Traducteur QSO One

Traduction vocale en direct pour les QSO radioamateur passés avec le logiciel **QSO One** (DMR, EchoLink, AllStarLink…), sous Windows.

- **RX** : le correspondant est écouté, transcrit, traduit dans votre langue, puis lu à voix haute.
- **TX** : vous parlez (ou tapez) dans votre langue ; la traduction est émise à voix haute dans QSO One, avec appui automatique sur le PTT.

La reconnaissance et la traduction passent par **Gemini** (clé payante) ou **Groq** (clé gratuite), avec relais automatique de l'un vers l'autre. La voix est produite par edge-tts.

## Pour utiliser le logiciel

Lisez le **[manuel d'utilisation](MANUEL_UTILISATION.md)** : installation, clés API, branchements audio avec deux câbles virtuels, réglages et dépannage.

Le programme prêt à l'emploi est `Traducteur QSO One.exe` : aucune installation de Python n'est nécessaire.

## Pour modifier ou améliorer le logiciel

### Contenu

| Fichier | Rôle |
|---|---|
| `traducteur_qso_one.pyw` | Tout le programme (interface Tkinter, audio, reconnaissance, traduction, voix). |
| `tests/` | Tests automatiques (`unittest`, sans appel réseau). |
| `creer_traducteur_exe.bat` | Fabrique `Traducteur QSO One.exe` avec PyInstaller. |
| `traducteur_qso_one.ico` | Icône du programme. |
| `MANUEL_UTILISATION.md` | Manuel pour les utilisateurs. |

### Installer et lancer depuis le code

Il faut Python 3 pour Windows (le programme a été testé avec Python 3.15).

```
pip install sounddevice soundfile scipy numpy requests deep-translator edge-tts SpeechRecognition
py traducteur_qso_one.pyw
```

Facultatif : `pip install faster-whisper` ajoute un secours de reconnaissance local (hors ligne), utilisé quand Gemini et Groq sont tous deux indisponibles.

Les clés API se mettent dans `groq_key.txt` et/ou `gemini_key.txt`, à côté du programme (ou dans les réglages de la fenêtre). La variable d'environnement `GROQ_API_KEY` est aussi acceptée.

### Lancer les tests

Depuis ce dossier :

```
py -m unittest -v tests.test_indicatifs tests.test_langue
```

- `tests/test_indicatifs.py` : regroupement des indicatifs épelés en alphabet OTAN, correction d'un indicatif mal reconnu, indicatifs tapés, « 73 de ».
- `tests/test_langue.py` : détection automatique de la langue du correspondant (réponses de Gemini et Groq simulées).

### Fabriquer l'exe

Double-cliquez sur `creer_traducteur_exe.bat` (quelques minutes). L'exe apparaît dans ce dossier.

### Repères dans le code

Le code et ses commentaires sont en français. Les grandes parties de `traducteur_qso_one.pyw`, dans l'ordre :

1. **Réglages et constantes** : modèles, délais, langues (`LANGS`), langues détectables (`LANGUES_DETECTEES`).
2. **Règles radio** (`REGLES_RADIO`) : la consigne commune envoyée aux modèles (glossaire radioamateur, indicatifs, codes Q…).
3. **Indicatifs** : `compacter_indicatifs`, `aligner_indicatifs`, `restaurer_indicatifs`, `garder_de`, `parlable`.
4. **Traduction** : Gemini (`gemini_audio`, `traduire_gemini`), Groq (`groq_transcrire`, `groq_traduire`), secours Google Translate et MyMemory.
5. **Audio** : découpage des phrases RX (`Segmenteur`), enregistrement TX, lecture, voix edge-tts.
6. **Interface** : la classe `App` (fenêtre, boucles RX et TX, journal, indicatifs du QSO).

### Règles à respecter

- **Ne publiez jamais de clé API**, ni vos journaux de QSO. Le `.gitignore` les exclut déjà.
- Après une modification, relancez les tests ; ajoutez un test pour tout bug corrigé.
