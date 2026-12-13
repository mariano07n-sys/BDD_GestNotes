# BDD_GestNotes

UE INF1327 — Bases du génie logiciel — Assurance qualité et test de logiciel

**TP 2 : BDD avec Gherkin, Behave, Selenium et le modèle Page Object**

- Langage : Python 3.10 ou plus
- Outils : Behave, Selenium et Google Chrome
- Modalité : binômes

## Objectif

Rédiger avec le métier des scénarios d’acceptation en français, les automatiser
avec Behave et Selenium, puis signaler les défauts constatés dans un rapport
d’anomalies accompagné de captures d’écran.

Le projet porte sur GestNotes Web : un enseignant se connecte, saisit les notes
des éléments constitutifs (EC) d’une UE et consulte la moyenne, la mention et la
décision.

> **Ne modifiez pas `app/index.html`.** Les scénarios doivent révéler les défauts
> de l’application ; consignez-les dans le rapport d’anomalies.

## Équipe

| Membre | GitHub | Exercices pris en charge |
|--------|--------|--------------------------|
| HOUEGBELO Uriel | urielhgb7@gmail.com  |Exercice bonus|
| DJEHOUNGO Expedy | expedy4@gmail.com  | Exercice 5 |
| AMEHO F. Grâce | fifamegrace08@gmail.com | Exercice 3 |
| HOUTCHOU Mariano | marianohoutchoupro07@gmail.com | Exercice 4 |
| MONNOUKOUN Hironde | mnkgesse@gmail.com | Exercice 2 |
| AGBOTON Jordy | jordyagboton930@gmail.com | Exercice 1|

## Installation et exécution

1. Installez Python 3.10 ou plus et Google Chrome.
2. Ouvrez un terminal à la racine du projet et installez les dépendances :

```bash
python -m venv .venv
# Windows : .venv\Scripts\activate
# Linux/macOS : source .venv/bin/activate
pip install -r requirements.txt
```

3. Lancez les scénarios :

```bash
behave
```

Chrome s’ouvre pour exécuter les scénarios. Pour lancer Behave en mode invisible,
une seule fonctionnalité ou un scénario précis :

```bash
behave -D headless=oui
behave features/saisie_notes.feature
behave -n "Mot de passe incorrect"
```

En cas d’échec, une capture d’écran est enregistrée dans `captures/`. Joignez-la
à la fiche d’anomalie correspondante. Vous pouvez également ouvrir
`app/index.html` dans un navigateur pour tester l’application manuellement.

## Architecture du projet

Organisez les fichiers selon cette structure. Les fichiers de scénarios et les
pages objets sont à créer ou à compléter selon les exercices :

```text
tp2_bdd_gestnotes/
├── app/
│   └── index.html                    application fournie — ne pas modifier
├── features/
│   ├── connexion.feature             scénarios de connexion (Ex. 1)
│   ├── saisie_notes.feature          scénarios de saisie et résultats (Ex. 3 et 4)
│   └── steps/
│       ├── connexion_steps.py        étapes Behave de connexion (Ex. 1)
│       └── notes_steps.py            étapes Behave de saisie et résultats (Ex. 3 et 4)
├── pages/
│   ├── page_connexion.py             Page Object de la connexion
│   └── page_notes.py                 Page Object des notes et résultats (Ex. 2)
├── captures/                         captures d’écran des échecs
├── requirements.txt                  dépendances Python
├── rapport_anomalies.pdf             rapport et fiches d’anomalies
└── README.md
```

Pour le bonus, ajoutez `features/modifier_note.feature` avec les scénarios BDD
de la fonctionnalité demandée. Les étapes Behave doivent passer par les pages
objets (`pages/`) pour interagir avec l’application, sans utiliser Selenium
directement.

## Cahier des charges couvert

- **Connexion (F1)** : connexion avec `prof@univ.edu` / `Prof2026!`, champs
  obligatoires, identifiants incorrects, blocage après trois échecs consécutifs,
  remise à zéro du compteur après une connexion réussie et déconnexion avec
  effacement des EC.
- **Saisie d’un EC (F2)** : nom obligatoire, coefficient entier de 1 à 10,
  note comprise entre 0 et 20 (virgule ou point comme séparateur décimal).
  Les validations se font dans l’ordre nom, coefficient, note ; un EC refusé
  n’est pas ajouté. Les notes sont affichées avec une virgule.
- **Résultats de l’UE (F3)** : moyenne pondérée affichée avec deux décimales,
  mentions selon les seuils du sujet, décision tenant compte de la moyenne et
  des notes strictement inférieures à 5. Les résultats se mettent à jour après
  chaque ajout ou suppression. Sans EC, moyenne, mention et décision affichent
  « — ».

## Travail demandé

| Exercice | Travail attendu | Points |
|----------|-----------------|--------|
| 1 | Scénarios de connexion F1 dans `features/connexion.feature` et étapes dans `features/steps/connexion_steps.py` | 4 |
| 2 | Compléter les méthodes manquantes de `pages/page_notes.py` | 2 |
| 3 | Scénarios de saisie F2 dans `features/saisie_notes.feature` et étapes dans `features/steps/notes_steps.py` | 4 |
| 4 | Scénarios de résultats F3 : moyenne pondérée, limites des mentions, note éliminatoire et suppression d’un EC | 4 |
| 5 | Exécuter les scénarios et rédiger les fiches d’anomalies avec captures | 3 |
| Qualité | Scénarios lisibles par le métier, étapes réutilisées et aucun appel Selenium dans les étapes | 3 |
| **Total** | | **20** |
| Bonus | Écrire d’abord `modifier_note.feature` en Gherkin (au moins trois scénarios, dont un cas d’erreur) pour une fonctionnalité non implémentée | **+2** |

Les étapes Behave décrivent le comportement attendu et délèguent les interactions
avec l’interface aux pages objets ; elles ne pilotent pas directement Selenium.
Pour le bonus, les scénarios sont écrits avant tout développement et peuvent
échouer ou être signalés comme non implémentés.

## Livrables

Déposez une archive `TP2_NOM1_NOM2.zip` contenant les dossiers `features/` et
`pages/`, le dossier `captures/` et le rapport d’anomalies. Pour chaque anomalie,
indiquez le scénario Gherkin en échec, la règle non respectée et joignez la
capture d’écran.
