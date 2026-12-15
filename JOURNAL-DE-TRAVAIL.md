# Journal de travail : TD E-commerce FlightPHP

> Fichier à remplir **pendant** le TD (et non à la fin) et à rendre à la racine du dépôt Git, sous le nom `JOURNAL-DE-TRAVAIL.md`.
> Chaque ligne doit permettre d'identifier **qui** a fait **quoi**, **quand**, avec **quel commit** et **quel prompt**.
> Supprimer les lignes d'exemple (marquées *Exemple*) avant le rendu.

---

## 1. Identification

| Champ | Valeur |
|---|---|
| Promotion / groupe | Promotion 19 | Groupe A
| Date du TD | 15/12/26 |
| Dépôt Git (URL) | https://github.com/Shaina-lalao/ecommerce-20261215 |
| Branche rendue | `main` |
| Dernier commit rendu (hash) | |
| Lien vers le dépôt public ou accès donné à l'enseignant | https://github.com/Shaina-lalao/ecommerce-20261215|

### Membres du groupe

| N° | Nom | Prénom | Numéro d'étudiant | E-mail | Identifiant Git (pseudo et e-mail des commits) |
|---|---|---|---|---|---|
| 1 |RAKOTONANAHARY |Shaina Lalao |ETU004733 |shainalalao@gmail.com |Shaina-lalao |
| 2 |LANJASOA  |Vola Fitiavana|ETU004741 |lanjamiora20@gmail.com |lanjamiora20-dev |

> L'identifiant Git doit correspondre aux auteurs des commits (`git config user.name` et `git config user.email`). Chaque membre fait ses propres commits depuis son compte.

---

## 2. Répartition des tâches

Une ligne par étape du sujet. Le statut prend l'une des valeurs : `à faire`, `en cours`, `terminé`, `non fait`.

| Étape | Tâche | Responsable principal | Aide apportée par | Statut | Commits (hash courts) |
|---|---|---|---|---|---|
| 0 | Installation FlightPHP, layout, header, footer, chemins `/assets` |  ETU004741| ETU004733| termine| Depot initial|
| 1 | Table `categorie`, menu issu de la base |ETU004733 |ETU004733 |termine |Categorie creee |
| 2 | Table `produit`, liste des produits d'une catégorie |ETU004741 |ETU004741 | termine | Liste des produits |
| 3 | Fiche produit | ETU004733|ETU004733 | termine |Produits  |
| 4 | Backoffice : ajout et liste |ETU004741 |ETU004741 |en cours | |
| 5 | Backoffice : modification | ETU004733 | ETU004733 |termine |Update cree |
| 6 | Backoffice : suppression, photos multiples | | | | |
| 7 | CRUD catégorie, validations |ETU004733| ETU004733|en cours | |

---

## 3. Journal chronologique

Une entrée par séance de travail et par personne. Écrire l'entrée au moment du travail.

| Date | Début | Fin | Auteur | Étape | Travail réalisé | Fichiers touchés | Commit(s) | Résultat (OK, partiel, bloqué) |
|---|---|---|---|---|---|---|---|---|
| 15/12/2026 | 15:02 | 15:19 | Shaina RAKOTONANAHARY| 1 | Création de `categorie`, fonction `liste_categories()`, menu en boucle | `sql/schema.sql`, `app/models/categorie.php`, `app/views/partials/header.php` | `a1b2c3d` | OK |
| 15/12/2026| 15:02 | 15:30|Vola LANJASOA | 2| Creation de la table 'produit' , liste des produits d'une categorie | sql/schema.sql, app/models/produits.php| |
| 15/12/2026| 15:20|15:48 |Shaina RAKOTONANAHARY |3 |Fiche d'un produit clique |app/models/produits.php, public/index.php | | |
| 15/12/2026| 15:31| 15:56 |Vola LANJASOA |4 |Ajout et Liste | | | |

---

## 4. Journal des prompts (usage d'une IA)

Tout prompt envoyé à une IA (ChatGPT, Claude, Copilot, Gemini, etc.) est consigné ici, y compris les questions courtes. Le prompt est copié **tel quel**. Si aucune IA n'a été utilisée, l'écrire clairement : « Aucune IA utilisée ».

Un bloc par prompt. Copier le modèle.

### Prompt n° 1

- **Date et heure : 15:20**
- **Auteur :** Shaina RAKOTONANAHARY
- **Outil et modèle :** GEMINI
- **Étape concernée :** Creation de la table `categories`
- **Objectif visé :** Comprendre dans quelle page il faut mettre la fonction 

**Prompt envoyé :**

```text
Appeler cette fonction dans la fonction page() pour que le header reçoive toujours.
Dans cette phrase, ou dois-je mettre la fonction dans quelle page ?
```

**Réponse de l'IA (résumé en 2 à 5 lignes) :**

> Cela signifie créer une fonction utilitaire page() dans public/index.php.

**Utilisation de la réponse :** `utilisée telle quelle` / `utilisée après modification` / `rejetée`

- **Modifications faites par l'étudiant et raison :** Ajout de la fonction dans public/index.php pour pouvoir connaitre comment l'appeller dans la page `home.php`
- **Vérification :** test dans le navigateur
- **Fichier(s) et commit concernés :** Categories.php + Categorie creee
- **Explication personnelle :** Dans la page `categories.php` , il y a une fonction `liste_categories` qui va prendre toutes les categories dans la table `categorie`. Puis afficher ces categories dans la page `home.php`

### Prompt n° 2

- **Date et heure :** 15:09
- **Auteur :** Vola LANJASOA
- **Outil et modèle :** ChatGPT
- **Étape concernée :** Creation de la table `produit`
- **Objectif visé :** Creation de la colonne `id` en `auto increment`

**Prompt envoyé :**

```text
Est ce que c'est la meme maniere de faire avec MySQL de creer un id autoincremente avec SQLITE ?
```

**Réponse de l'IA (résumé) :**

> Non, en SQLite attribut automatiquement un nouvel identifiant la forme INTEGER PRIMARY KEY AUTOINCREMENT. Mais elle est rarement necessaire .

**Utilisation de la réponse :**

- **Modifications faites par l'étudiant et raison :** Modification de la creation de la colonne id AUTOINCREMENT
- **Vérification :** Insertion de la table dans SQLite
- **Fichier(s) et commit concernés :** schema.sql + Depot base cree
- **Explication personnelle :** Si on utilise le meme concept que MySQL comme AUTO_INCREMENT alors cela provoque une erreur

*(ajouter autant de blocs que nécessaire)*

### Récapitulatif des prompts

| N° | Auteur | Étape | Utilisation (telle quelle, modifiée, rejetée) | Commit |
|---|---|---|---|---|
| 1 | Shaina RAKOTONANAHARY | 1 |telle quelle | Categorie creee|
| 2 | Vola LANJASOA| 2 |telle quelle |Depot base cree |

---

## 5. Difficultés rencontrées

| Date | Auteur | Étape | Problème (message d'erreur exact) | Cause trouvée | Solution appliquée | Source utilisée (cours, documentation, IA, camarade) |
|---|---|---|---|---|---|---|
| 15/12/26|Shaina RAKOTONANAHARY |1 |Erreur lors de l'actualisation dans le navigateur |Pas d'appel de la fonction dans `/public/index.php` |Ajoute une route dans cette page |IA |
|15/12/26|Vola LANJASOA | 2 | Affichage dans le navigateur ( La page ne s'affiche pas mais reste en mode research ) | Variable `$cats` est indefinie dans `public/index.php` | Ajout de la variable `$cats` | Lecture du code

---

## 6. Contribution et compréhension

### Contribution de chaque membre

Coller ici le résultat de la commande suivante, exécutée à la fin du TD :

```text
git shortlog -sne --all
```

| Membre | Nombre de commits | Part estimée du travail (%) | Parties réalisées |
|---|---|---|---|
| | | | |
| | | | |

### Questions de compréhension (réponses individuelles, 3 lignes maximum)

| Question | Réponse de l'étudiant 1 | Réponse de l'étudiant 2 |
|---|---|---|
| Pourquoi les chemins `assets/...` du template ont-ils été remplacés par `/assets/...` ? | | |
| Pourquoi utilise-t-on une requête préparée au lieu de concaténer l'identifiant dans le SQL ? | | |
| Pourquoi la suppression d'un produit passe-t-elle par POST et non par un lien simple ? | | |
| Quelle partie du code a été la plus difficile à écrire, et pourquoi ? | | |

---

## 7. Auto-évaluation

| Étape | Terminé (oui, partiel, non) | Reste à faire ou limites connues |
|---|---|---|
| 0 | OUI | |
| 1 | OUI | |
| 2 | OUI| |
| 3 | OUI| |
| 4 | NON| |
| 5 | OUI| |
| 6 | NON| |
| 7 | NON|Creation de la fonction : DELETE ,  |

---

## 8. Liste de contrôle avant rendu

- [x] Le dépôt est accessible à l'enseignant (public ou accès accordé)
- [x] Le lien du dépôt et le hash du dernier commit sont renseignés (section 1)
- [x] Tous les membres ont des commits à leur nom
- [ ] Les messages de commit suivent le format `[etape-N] description courte`
- [x] Le fichier `sql/schema.sql` crée la base et insère des données de test
- [x] Le projet démarre avec `composer install` puis `php -S localhost:8000 -t public`
- [ ] Les sections 2, 3, 4 et 6 sont remplies
- [x] Chaque prompt IA figure dans la section 4, avec son auteur
- [x] Les lignes d'exemple ont été supprimées

