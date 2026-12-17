# Dashboard Rails

Application web Ruby on Rails de gestion de statistiques, connectée à MariaDB/MySQL.

## Fonctionnalités

- Affichage d'un tableau de bord des statistiques (`/dashboard`).
- Récupération des données au format JSON (`GET /stats/data`).
- Création, modification et suppression de statistiques (`POST`, `PATCH`, `DELETE /stats`).

## Prérequis

- Ruby (version compatible avec Rails 8.1)
- Bundler
- MariaDB ou MySQL
- Git

## Installation

1. Cloner le dépôt :

   ```bash
   git clone <url-du-depot>
   cd dashboard-rails
   ```

2. Installer les dépendances :

   ```bash
   bundle install
   ```

3. Créer le fichier `.env` à la racine du projet (ce fichier ne doit pas être versionné) :

   ```env
   DASHBOARD_RAILS_DATABASE_PASSWORD=mot_de_passe_exemple
   ```

4. Adapter `config/database.yml` pour lire le mot de passe depuis l'environnement et utiliser l'utilisateur de la base :

   ```yaml
   default: &default
     adapter: mysql2
     encoding: utf8mb4
     pool: <%= ENV.fetch("RAILS_MAX_THREADS") { 5 } %>
     username: dashboard
     password: <%= ENV["DASHBOARD_RAILS_DATABASE_PASSWORD"] %>
     host: 127.0.0.1
   ```

5. Créer l'utilisateur MariaDB (à adapter, avec le même mot de passe que dans `.env`) :

   ```sql
   CREATE USER 'dashboard'@'127.0.0.1' IDENTIFIED BY 'mot_de_passe_exemple';
   GRANT ALL PRIVILEGES ON *.* TO 'dashboard'@'127.0.0.1';
   FLUSH PRIVILEGES;
   ```

6. Créer et migrer la base de données :

   ```bash
   bin/rails db:create db:migrate
   ```

## Lancement

```bash
bin/rails server
```

Puis ouvrir `http://localhost:3000/dashboard`.

## Tests

Les tests sont écrits avec Minitest. Pour lancer ceux du contrôleur des statistiques :

```bash
bin/rails test test/controllers/stats_controller_test.rb
```

Résultat attendu :

```
3 runs, 5 assertions, 0 failures, 0 errors, 0 skips
```

Les tests couvrent :

- l'affichage du tableau de bord (`GET /dashboard`) ;
- la récupération des données (`GET /stats/data`) ;
- la création d'une statistique (`POST /stats`) avec enregistrement en base, réponse `201 Created`.

Pour lancer toute la suite :

```bash
bin/rails test
```

## Structure principale

- `app/controllers/stats_controller.rb` : actions du tableau de bord et CRUD des statistiques.
- `app/models/stat.rb` : modèle `Stat`.
- `db/schema.rb` : table `stats` (colonnes `label`, `value`, `created_at`, `updated_at`).
- `test/controllers/stats_controller_test.rb` : tests du contrôleur.

## Sécurité

- Ne jamais versionner le fichier `.env` (ajouter `.env` à `.gitignore`).
- Remplacer `mot_de_passe_exemple` par un mot de passe réel uniquement en local.