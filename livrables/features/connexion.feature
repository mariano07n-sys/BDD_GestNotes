# language: fr
Fonctionnalité: Connexion d'un enseignant
  En tant qu'enseignant
  Je veux me connecter à GestNotes Web
  Afin de saisir les notes de mes étudiants

  Contexte:
    Étant donné que je suis sur la page de connexion

  Scénario: Connexion réussie avec des identifiants valides
    Quand je me connecte avec l'e-mail "prof@univ.edu" et le mot de passe "Prof2026!"
    Alors la page de saisie des notes est affichée
    Et je vois "Connecté : prof@univ.edu"

  Scénario: Mot de passe incorrect
    Quand je me connecte avec l'e-mail "prof@univ.edu" et le mot de passe "faux"
    Alors le message de connexion est "Identifiants incorrects"

  Plan du scénario: Champs obligatoires
    Quand je me connecte avec l'e-mail "<email>" et le mot de passe "<mot_de_passe>"
    Alors le message de connexion est "Veuillez remplir tous les champs"

    Exemples:
      | email         | mot_de_passe |
      |               | Prof2026!    |
      | prof@univ.edu |              |
      |               |              |

  Scénario: Blocage après 3 échecs consécutifs
    Quand je me connecte avec l'e-mail "prof@univ.edu" et le mot de passe "faux1"
    Et je me connecte avec l'e-mail "prof@univ.edu" et le mot de passe "faux2"
    Et je me connecte avec l'e-mail "prof@univ.edu" et le mot de passe "faux3"
    Alors le message de connexion est "Compte bloqué pendant 15 minutes"
    Et le bouton de connexion est désactivé

  Scénario: Deux échecs suivis d'une connexion réussie ne bloquent pas le compte
    Quand je me connecte avec l'e-mail "prof@univ.edu" et le mot de passe "faux1"
    Et je me connecte avec l'e-mail "prof@univ.edu" et le mot de passe "faux2"
    Et je me connecte avec l'e-mail "prof@univ.edu" et le mot de passe "Prof2026!"
    Alors la page de saisie des notes est affichée

  Scénario: Déconnexion après connexion
    Quand je me connecte avec l'e-mail "prof@univ.edu" et le mot de passe "Prof2026!"
    Et je me déconnecte
    Alors la page de connexion est affichée