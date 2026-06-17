# GARAGIX Mobile

GARAGIX Mobile est une application Flutter connectée à une API Spring Boot pour le suivi des activités d’un garage automobile.

## Objectif

L’application mobile a été pensée pour permettre à terme :

- la gestion des clients
- la gestion des mécaniciens
- la gestion des véhicules
- la gestion des réparations
- la consultation des statistiques du garage

## État actuel

Pour le moment, la version Flutter utilise uniquement :

- le dashboard
- le module réparations

L’accès mobile actuel est réservé au profil :

- `ADMIN`

## Fonctionnalités disponibles

- connexion administrateur
- tableau de bord
- statistiques des réparations
- liste des réparations
- création d’une réparation
- consultation du profil
- déconnexion

## Technologies utilisées

### Mobile
- Flutter
- Dart

### Backend consommé
- Spring Boot
- Spring Security
- JWT
- PostgreSQL
- Swagger / OpenAPI

## API

L’application mobile consomme actuellement les endpoints liés :

- à l’authentification
- au dashboard administrateur
- aux réparations

## Documentation API

### Swagger UI
`http://localhost:8383/swagger-ui/index.html`

### OpenAPI JSON
`http://localhost:8383/v3/api-docs`

## Lancement du projet

### Prérequis

- Flutter SDK
- Dart SDK
- un émulateur ou un téléphone
- le backend GARAGIX démarré

### Installation

```bash
flutter pub get
