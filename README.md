# 🚗 Application de Gestion de Garage - Frontend Flutter

## 📌 Objectif

Développer une application Flutter permettant de gérer l'activité d'un garage automobile en consommant des API REST Spring Boot.

L'application doit permettre :

* Gestion des clients
* Gestion des mécaniciens
* Gestion des véhicules
* Gestion des réparations
* Consultation des statistiques du garage

---

# 🏗️ Architecture Générale

```text
Flutter Mobile
       │
       │ HTTP/JSON
       ▼
Spring Boot REST API
       │
       ▼
PostgreSQL
```

## Répartition des responsabilités

### Flutter

* Interface utilisateur
* Validation des formulaires
* Gestion de l'état
* Consommation des API REST
* Navigation

### Spring Boot

* Logique métier
* Validation métier
* Sécurité
* Persistance des données

### PostgreSQL

* Stockage des données

---

# 📂 Architecture Flutter

Nous adoptons une architecture :

```text
Feature First + Clean Architecture
```

Cette architecture permet :

* Une meilleure maintenabilité
* Une meilleure testabilité
* Une forte séparation des responsabilités
* Une évolutivité facilitée

---

# Structure du projet

```text
lib/
│
├── core/
│
├── shared/
│
├── features/
│
│   ├── clients/
│   ├── mecaniciens/
│   ├── vehicules/
│   └── reparations/
│
└── main.dart
```

---

# Core

Le dossier `core` contient les composants transverses de l'application.

```text
core/
│
├── constants/
├── network/
├── routes/
├── theme/
├── exceptions/
└── utils/
```

## Pourquoi ?

Ces éléments sont utilisés par toutes les fonctionnalités.

Exemples :

* Configuration API
* Routes globales
* Gestion des erreurs
* Thème de l'application

---

# Architecture d'une fonctionnalité

Exemple :

```text
features/clients
```

```text
clients/
│
├── data/
├── domain/
└── presentation/
```

---

# Couche Domain

Contient les concepts métier.

```text
domain/
│
├── entities/
├── repositories/
└── usecases/
```

---

## Entities

Représentent les objets métier.

Exemple :

```dart
class Client {
  final int id;
  final String nom;
  final String prenom;
  final String telephone;
}
```

### Pourquoi ?

L'entité ne dépend :

* ni de Flutter
* ni d'une API REST
* ni d'une base de données

Elle représente uniquement le métier.

---

## Repository Interface

Déclare les opérations disponibles.

```dart
abstract class ClientRepository {
  Future<List<Client>> getAll();
  Future<Client> create(Client client);
}
```

### Pourquoi ?

Le domaine ne doit pas connaître la source des données.

---

## Use Cases

Contiennent les actions métier.

Exemples :

```text
GetClients
CreateClient
UpdateClient
DeleteClient
```

### Pourquoi ?

Chaque cas d'utilisation possède une responsabilité unique.

---

# Couche Data

Contient les détails techniques.

```text
data/
│
├── datasources/
├── models/
└── repositories/
```

---

## Models

Les modèles représentent les données reçues ou envoyées aux API.

Exemple :

```dart
class ClientModel extends Client {
  ...
}
```

Ils contiennent :

```dart
fromJson()
toJson()
```

### Pourquoi ?

Le JSON ne doit pas polluer le domaine métier.

---

## Datasources

Responsables des appels API.

Exemple :

```dart
class ClientRemoteDataSource
```

Méthodes :

```dart
getClients()
createClient()
updateClient()
deleteClient()
```

### Pourquoi ?

Centraliser les appels HTTP.

---

## Repository Implementation

Implémentation concrète du repository.

```dart
class ClientRepositoryImpl
```

### Pourquoi ?

Faire le lien entre :

```text
Domain
     ↓
Repository
     ↓
Datasource
```

---

# Couche Presentation

Contient l'interface utilisateur.

```text
presentation/
│
├── pages/
├── widgets/
└── providers/
```

---

## Pages

Écrans complets.

Exemples :

```text
client_list_page.dart
client_form_page.dart
```

---

## Widgets

Composants réutilisables.

Exemples :

```text
client_card.dart
garage_button.dart
loading_widget.dart
```

---

## Providers

Gestion de l'état avec Riverpod.

### Pourquoi Riverpod ?

* Moderne
* Type-safe
* Testable
* Très populaire dans l'écosystème Flutter

---

# Gestion des appels API

## Bibliothèque

```yaml
dio:
```

### Pourquoi Dio ?

* Interceptors
* Gestion JWT
* Logs
* Timeout
* Gestion centralisée des erreurs

---

## ApiClient

```text
core/network/api_client.dart
```

Responsable de :

* Configuration baseUrl
* Timeout
* Authentification
* Logging

---

# Navigation

Bibliothèque :

```yaml
go_router:
```

### Pourquoi ?

* Navigation moderne
* Navigation déclarative
* Gestion facile des paramètres
* Deep Linking

---

# Fonctionnalités Métier

## Clients

CRUD complet

Informations :

* Nom
* Prénom
* Téléphone
* Adresse

---

## Mécaniciens

CRUD complet

Informations :

* Nom
* Spécialité
* Téléphone

---

## Véhicules

CRUD complet

Informations :

* Immatriculation
* Marque
* Modèle
* Année

Association :

```text
Un véhicule appartient à un client
```

---

## Réparations

CRUD complet

Informations :

* Description
* Date
* Coût
* Statut

Association :

```text
Une réparation concerne un véhicule
Une réparation est effectuée par un mécanicien
```

---

# Modèle Conceptuel

```text
Client
  │
  └───< Véhicule
            │
            └───< Réparation >─── Mécanicien
```

---

# Gestion des erreurs

Créer une hiérarchie d'exceptions :

```text
ServerException
NetworkException
UnauthorizedException
ValidationException
```

Pourquoi ?

Permettre une gestion centralisée des erreurs.

---

# Dépendances recommandées

```yaml
dio:
flutter_riverpod:
go_router:
json_annotation:
json_serializable:
intl:
flutter_hooks:
```

---

# Ordre d'implémentation

## Étape 1

Initialisation du projet Flutter

```bash
flutter create garage_app
```

---

## Étape 2

Configuration architecture

```text
core
shared
features
```

---

## Étape 3

Configuration Dio

---

## Étape 4

Configuration GoRouter

---

## Étape 5

Configuration Riverpod

---

## Étape 6

Développement du module Client

---

## Étape 7

Développement du module Mécanicien

---

## Étape 8

Développement du module Véhicule

---

## Étape 9

Développement du module Réparation

---

## Étape 10

Dashboard et statistiques

---

# Bonnes pratiques

✅ Une classe = une responsabilité

✅ Toujours utiliser des interfaces de repository

✅ Ne jamais appeler Dio directement depuis les pages

✅ Utiliser Riverpod pour l'état

✅ Utiliser des UseCases

✅ Utiliser des Models distincts des Entities

✅ Centraliser la configuration réseau

✅ Organiser le projet par fonctionnalité

✅ Respecter la Clean Architecture

---

# Résultat attendu

Une application Flutter :

* Professionnelle
* Maintenable
* Testable
* Évolutive
* Conforme aux standards utilisés dans les projets d'entreprise
* Facilement extensible pour intégrer authentification, rôles et permissions à l'avenir
