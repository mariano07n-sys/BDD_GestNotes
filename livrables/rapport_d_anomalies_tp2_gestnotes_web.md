# Rapport d'anomalies - TP2 GestNotes Web

Équipe : AGBOTON Jordy - AMEHO F. Grâce - DJEHOUNGO Expedy - HOUEGBELO Uriel - HOUTCHOU Mariano - MONNOUKOUN Hironde

Grille de sévérité utilisée :
- Critique : résultat faux sans erreur visible, ou décision académique / sécurité erronée (crédits, validation, blocage d'accès).
- Majeure : règle du cahier des charges violée avec effet visible, ou exception inattendue.
- Mineure : donnée incorrecte acceptée sans effet sur les calculs.

---

## Bilan de l'exécution des tests automatisés (Behave / Selenium)

- **Commande exécutée :** `behave -D headless=oui`
- **Périmètre testé :** Application `GestNotes Web` (`app/index.html`, conservée intacte sans aucune modification)
- **Résultats globaux :** 28 scénarios exécutés — **24 scénarios passés**, **4 scénarios en échec d'assertion**, **0 ignoré** (`123 étapes passées`, `4 échouées`, `4 ignorées`).
- **Preuves visuelles :** Captures d'écran générées automatiquement lors de chaque échec dans le dossier `captures/`.

---

## ANO-01
| Champ | Valeur |
|---|---|
| Titre | Absence de blocage du compte après 3 échecs consécutifs de connexion |
| Module / fonction | `app/index.html` — Authentification (`#vue-connexion`, `#btn-connexion`, `#message-connexion`) |
| Règle non respectée | Blocage temporaire pendant 15 minutes et désactivation du bouton de connexion après 3 tentatives infructueuses consécutives |
| Test qui révèle le défaut | `features/connexion.feature:29` — Scénario : *Blocage après 3 échecs consécutifs* |
| Données d'entrée | E-mail `"prof@univ.edu"` avec les mots de passe successifs `"faux1"`, `"faux2"`, `"faux3"` |
| Résultat attendu | Message `"Compte bloqué pendant 15 minutes"` affiché et bouton de connexion désactivé |
| Résultat obtenu | Message `"Identifiants incorrects"` affiché après la 3e tentative (`ASSERT FAILED: Message attendu : 'Compte bloqué pendant 15 minutes', affiché : 'Identifiants incorrects'`) |
| Preuve / Capture | Capture d'écran enregistrée dans `captures/` lors de l'échec du scénario *Blocage après 3 échecs consécutifs* |
| Sévérité (justifiée) | Majeure : la protection contre les tentatives répétées de connexion n'est pas appliquée et le message attendu n'apparaît pas. |
| Priorité proposée | Haute |

## ANO-02
| Champ | Valeur |
|---|---|
| Titre | Une moyenne égale à 14 reçoit la mention « Assez bien » au lieu de « Bien » |
| Module / fonction | `app/index.html` — Calcul de la mention d'une UE |
| Règle non respectée | Attribution des mentions aux bornes (de 14 à moins de 16 : « Bien ») |
| Test qui révèle le défaut | `features/resultats.feature:32` — Plan du scénario : *Attribuer la mention correspondant à chaque valeur limite -- @1.6* |
| Données d'entrée | EC `"Analyse"`, coefficient `"1"`, note `"14"` (moyenne calculée : `"14,00"`) |
| Résultat attendu | Mention affichée : `"Bien"` |
| Résultat obtenu | Mention affichée : `"Assez bien"` (`ASSERT FAILED: Mention attendue : 'Bien', mention affichée : 'Assez bien'`) |
| Preuve / Capture | Capture d'écran enregistrée dans `captures/` lors de l'échec du scénario *Attribuer la mention correspondant à chaque valeur limite -- @1.6* |
| Sévérité (justifiée) | Majeure : mention erronée affichée à la valeur frontière exacte de 14 (`14,00`). |
| Priorité proposée | Moyenne |

## ANO-03
| Champ | Valeur |
|---|---|
| Titre | La moyenne de l'UE n'est pas recalculée après la suppression d'un EC |
| Module / fonction | `app/index.html` — Gestion du tableau des EC et recalcul des résultats de l'UE |
| Règle non respectée | Mise à jour immédiate de la moyenne, de la mention et de la décision après suppression d'un EC |
| Test qui révèle le défaut | `features/resultats.feature:49` — Scénario : *Mettre à jour le tableau et les résultats après la suppression d'un EC* |
| Données d'entrée | Ajout de `"Analyse"` (coef `1`, note `8`) et `"Algèbre"` (coef `1`, note `16`), puis suppression de `"Analyse"` |
| Résultat attendu | Moyenne affichée : `"16,00"` (mention `"Très bien"`, décision `"UE validée"`) |
| Résultat obtenu | Moyenne affichée : `"12,00"` (`ASSERT FAILED: Moyenne attendue : '16,00', moyenne affichée : '12,00'`), correspondant à la moyenne avant suppression |
| Preuve / Capture | Capture d'écran enregistrée dans `captures/` lors de l'échec du scénario *Mettre à jour le tableau et les résultats après la suppression d'un EC* |
| Sévérité (justifiée) | Critique : un résultat chiffré faux (`12,00` au lieu de `16,00`) reste affiché après suppression d'un élément constitutif, sans erreur visible. |
| Priorité proposée | Haute |

## ANO-04
| Champ | Valeur |
|---|---|
| Titre | Une note décimale saisie avec une virgule (`14,5`) n'est pas enregistrée/affichée sous la forme attendue |
| Module / fonction | `app/index.html` — Saisie et validation d'un élément constitutif (EC) |
| Règle non respectée | Prise en compte des notes décimales saisies avec une virgule au même titre que le point |
| Test qui révèle le défaut | `features/saisie_notes.feature:19` — Plan du scénario : *Ajouter un EC avec une note décimale -- @1.1* |
| Données d'entrée | EC `"Analyse"`, coefficient `"3"`, note `"14,5"` |
| Résultat attendu | Ligne `{'nom': 'Analyse', 'coef': '3', 'note': '14,5'}` présente dans le tableau des EC et message d'erreur vide |
| Résultat obtenu | L'EC attendu n'est pas trouvé dans le tableau (`ASSERT FAILED: L'EC attendu n'a pas été trouvé : {'nom': 'Analyse', 'coef': '3', 'note': '14,5'}`) |
| Preuve / Capture | Capture d'écran enregistrée dans `captures/` lors de l'échec du scénario *Ajouter un EC avec une note décimale -- @1.1* |
| Sévérité (justifiée) | Majeure : la saisie d'une note décimale avec virgule échoue à produire la ligne attendue dans le tableau. |
| Priorité proposée | Moyenne |