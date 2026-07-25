# Gestion d'un Restaurant — JSP/Servlet

## Stack
- Java 17
- Jakarta Servlet 6.0 / JSP (Tomcat 10+)
- PostgreSQL
- Maven
- Docker (déploiement Render)

## Installation locale (VSCode)

1. **Extensions VSCode nécessaires** :
   - Extension Pack for Java
   - Tomcat for Java (par `Yuto Nishimine`) ou Community Server Connectors

2. **Prérequis machine** :
   - JDK 17
   - Apache Tomcat **10.x** (important : Tomcat 9 utilise `javax.*`, ce projet utilise `jakarta.*` — il faut Tomcat 10 ou plus)
   - PostgreSQL installé et lancé
   - Maven (`mvn -version` pour vérifier)

3. **Créer la base de données** :
   ```bash
   createdb restaurant_db
   psql -U postgres -d restaurant_db -f db/schema.sql
   ```

4. **Configurer la connexion** (optionnel, valeurs par défaut dans `DBConnection.java`) :
   - `DB_URL=jdbc:postgresql://localhost:5432/restaurant_db`
   - `DB_USER=postgres`
   - `DB_PASSWORD=postgres`

5. **Build et déploiement local** :
   ```bash
   mvn clean package
   ```
   Le fichier `target/restaurant-app.war` est généré. Dans VSCode, avec l'extension Tomcat, clic droit sur le serveur Tomcat configuré → "Add Deployment" → sélectionner le WAR généré.

   Ou en ligne de commande, copier le war dans `webapps/` de Tomcat :
   ```bash
   cp target/restaurant-app.war $CATALINA_HOME/webapps/
   $CATALINA_HOME/bin/startup.sh
   ```

6. Accéder à l'application : `http://localhost:8080/restaurant-app/`

## Déploiement sur Render

1. Pousser le projet sur GitHub.
2. Sur Render : **New +** → **Web Service** → connecter le repo.
3. Render détecte le `Dockerfile` automatiquement (choisir "Docker" comme environnement).
4. Ajouter une base **PostgreSQL** sur Render (New + → PostgreSQL), puis renseigner dans les variables d'environnement du service web :
   - `DB_URL` (fournie par Render, format `jdbc:postgresql://<host>:5432/<db>`)
   - `DB_USER`
   - `DB_PASSWORD`
5. Exécuter `db/schema.sql` sur la base Render (via `psql` en se connectant à l'URL externe fournie par Render).
6. Déployer — Render build l'image Docker et expose l'app.

## Structure du projet

```
restaurant-app/
├── pom.xml
├── Dockerfile
├── db/schema.sql
└── src/main/
    ├── java/com/restaurant/
    │   ├── model/       (TableRestaurant, Menu, Commande, LigneCommande, Reservation)
    │   ├── dao/          (accès BDD — TableDAO fait, les autres à venir)
    │   ├── servlet/      (contrôleurs — TableServlet fait, les autres à venir)
    │   └── util/         (DBConnection)
    └── webapp/
        ├── WEB-INF/views/ (JSP)
        ├── css/
        └── index.jsp
```

## État d'avancement

- [x] Config Maven/Tomcat/PostgreSQL/Docker
- [x] Module TABLE (CRUD complet, exemple de référence)
- [x] Module MENU (CRUD + recherche LIKE/ILIKE)
- [x] Module COMMANDE (CRUD multi-plats + gestion table occupée/libre)
- [x] Module RESERVER (CRUD + contrainte réservation, intégrée à COMMANDE)
- [x] Édition addition en PDF (iText7, route /addition?idcom=...)
- [x] Recette totale / Histogramme 6 mois (Chart.js) / Top 10 plats (route /rapport)
