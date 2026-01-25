# BiblioCloud – Application de prêt de livres

Cette application permet de gérer le prêt de livres entre différentes personnes. Elle a été réalisée dans le cadre du module **5ROR** et vise à pratiquer une application Ruby on Rails structurée, avec gestion de modèles, relations, CRUD, recherche et actions personnalisées.

---

## Objectifs du projet

L'objectif principal est d'offrir une interface simple pour :

- **Gérer une liste de livres**
- **Gérer une liste de personnes**
- **Attribuer un livre à une personne**
- **Savoir qui possède quel livre**
- **Permettre à une personne de rendre tous ses livres** en une seule action
- **Effectuer une recherche basique** dans les livres et personnes (titre/auteur pour les livres, nom/prénom pour les personnes)

---

## Stack technique

- **Ruby** : 4.0.1
- **Rails** : 8.1.2
- **Base de données** : SQLite (par défaut)
- **Authentification** : Aucun système d'authentification
- **Front-end** : Minimal (views ERB)

---

## Installation

1. **Cloner le projet**
   ```bash
   git clone <URL_DU_REPO>
   cd biblio_rails_app
   ```

2. **Installer les dépendances**
   ```bash
   bundle install
   ```

3. **Préparer la base de données**
   ```bash
   bin/rails db:create
   bin/rails db:migrate
   ```

4. **(Optionnel) Ajouter des données de test**  
   Vérifiez le contenu du fichier `db/seeds.rb`, puis lancez :
   ```bash
   bin/rails db:seed
   ```

---

## Lancement de l'application

Pour démarrer le serveur Rails :

```bash
bin/rails s
```

Puis ouvrir dans votre navigateur : [http://localhost:3000](http://localhost:3000)

---

## Fonctionnalités principales

### Livres
- Création, édition, suppression.
- Indication du statut :
  - **Disponible**
  - **Emprunté par Nom Prénom**
- Recherche par titre ou auteur.

### Personnes
- Création, édition, suppression.
- Liste des livres empruntés.
- Bouton **"Rendre tous les livres"**.
- Recherche par nom ou prénom.

### Prêts
- Attribution d'un livre depuis sa page.
- Suppression de l'attribution (livre rendu).
- Rendre tous les livres d'une personne (mise à jour en une seule requête SQL).

---

## Arborescence principale

```text
app/
  controllers/
  models/
  views/
config/
db/
```

---

## Commandes utiles

| Commande | Description |
| :--- | :--- |
| `bin/rails s` | Lancer le serveur |
| `bin/rails console` | Console Ruby/Rails |
| `bin/rails db:migrate` | Appliquer les migrations |
| `bin/rails db:rollback` | Annuler la dernière migration |
| `bin/rails generate` | Générer des fichiers Rails |

---

**Paul Theillard – M2 Hesias**  
Projet réalisé pour le module **5ROR**.
