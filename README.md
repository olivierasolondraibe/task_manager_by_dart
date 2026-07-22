# 📋 Task Manager CLI - Dart

Une application de gestion de tâches en ligne de commande robuste et performante développée en **Dart pur** (sans Flutter).

Ce projet offre une solution complète pour gérer vos tâches quotidiennes directement depuis votre terminal avec une persistance des données en JSON.

---

## 🎯 Table des matières

- [Fonctionnalités](#-fonctionnalités)
- [Prérequis](#-prérequis)
- [Installation](#-installation)
- [Utilisation](#-utilisation)
- [Architecture](#-architecture)
- [Technologies](#-technologies)
- [Tests](#-tests)
- [Exemples](#-exemples)
- [Structure du Projet](#-structure-du-projet)
- [Contribution](#-contribution)
- [Licence](#-licence)

---

## ✨ Fonctionnalités

### Gestion des tâches
- ✅ **Créer une tâche** - Ajouter une nouvelle tâche avec description
- ✅ **Définir une priorité** - Choisir entre `low`, `medium` ou `high`
- ✅ **Date limite optionnelle** - Ajouter une échéance à une tâche
- ✅ **Afficher les tâches** - Visualiser toutes les tâches avec leurs détails
- ✅ **Marquer comme terminée** - Marquer une tâche comme complétée
- ✅ **Supprimer une tâche** - Supprimer définitivement une tâche
- ✅ **Trier par priorité** - Organiser les tâches par niveau d'importance
- ✅ **Trier par date limite** - Organiser les tâches par échéance
- ✅ **Rechercher une tâche** - Filtrer les tâches par mot-clé
- ✅ **Sauvegarde automatique** - Persistance des données en JSON local

### Interface utilisateur
- 🎨 Interface en ligne de commande intuitive
- 📝 Affichage clair et organisé des tâches
- 🎯 Messages de confirmation pour chaque action
- ⚠️ Gestion des erreurs et validation des entrées

---

## 📋 Prérequis

Avant de commencer, assurez-vous que vous disposez de :

- **Dart SDK** (version 3.0 ou supérieure) - [Télécharger ici](https://dart.dev/get-dart)
- **Git** pour cloner le projet
- Un terminal (CMD, PowerShell, Bash, Zsh, etc.)

Vérifiez votre installation :
```bash
dart --version
```

---

## 🚀 Installation

### 1. Cloner le projet

```bash
git clone https://github.com/olivierasolondraibe/task_manager_by_dart.git
cd task_manager_by_dart
```

### 2. Télécharger les dépendances

```bash
dart pub get
```

### 3. Lancer l'application

```bash
dart run bin/main.dart
```

Ou directement :
```bash
dart bin/main.dart
```

---

## 💻 Utilisation

### Menu principal

Lors du lancement, l'application affiche un menu principal avec les options disponibles :

```
=== Task Manager CLI ===
1. Ajouter une tâche
2. Afficher toutes les tâches
3. Trier par priorité
4. Trier par date limite
5. Marquer une tâche comme terminée
6. Supprimer une tâche
7. Rechercher une tâche
8. Quitter
```

### Opérations disponibles

#### 1️⃣ **Ajouter une tâche**
L'application vous demandera :
- Description de la tâche
- Priorité (low / medium / high)
- Date limite (optionnelle, format: YYYY-MM-DD)

```
Entrez la description de la tâche: Faire les courses
Priorité (low/medium/high): medium
Date limite (YYYY-MM-DD) [optionnel, appuyez sur Entrée]: 2024-07-30
✅ Tâche ajoutée avec succès!
```

#### 2️⃣ **Afficher toutes les tâches**
Affiche la liste complète de vos tâches avec :
- ID unique
- Description
- Priorité (avec couleur)
- Statut (Terminée/En cours)
- Date limite (si existante)

#### 3️⃣ **Trier par priorité**
Affiche les tâches triées par ordre de priorité :
- HIGH (🔴 Haute)
- MEDIUM (🟡 Moyenne)
- LOW (🟢 Basse)

#### 4️⃣ **Trier par date limite**
Affiche les tâches triées par date limite (plus proche d'abord)

#### 5️⃣ **Marquer comme terminée**
Permet de marquer une tâche comme complétée :
```
Entrez l'ID de la tâche à marquer terminée: 1
✅ Tâche marquée comme terminée!
```

#### 6️⃣ **Supprimer une tâche**
Supprime définitivement une tâche de la liste

#### 7️⃣ **Rechercher une tâche**
Filtrez les tâches par mot-clé :
```
Entrez le mot-clé de recherche: courses
Résultats trouvés: 1
```

---

## 🏗️ Architecture

### Structure orientée objet

Le projet suit une architecture propre basée sur les classes Dart :

```
task_manager_by_dart/
├── bin/
│   └── main.dart              # Point d'entrée de l'application
├── lib/
│   ├── models/
│   │   └── task.dart          # Modèle de tâche
│   ├── services/
│   │   ├── task_service.dart  # Logique métier
│   │   └── storage_service.dart # Persistance JSON
│   └── utils/
│       └── validators.dart     # Validation des entrées
├── test/
│   └── task_manager_test.dart  # Tests unitaires
└── pubspec.yaml               # Dépendances du projet
```

### Composants principaux

#### **Task (Modèle)**
```dart
class Task {
  final int id;
  final String description;
  final TaskPriority priority;
  final bool isCompleted;
  final DateTime? deadline;
  final DateTime createdAt;
}
```

#### **TaskService**
Gère la logique métier :
- CRUD (Create, Read, Update, Delete) des tâches
- Tri par priorité et date limite
- Recherche et filtrage

#### **StorageService**
Gère la persistance des données :
- Sauvegarde en JSON
- Chargement depuis le fichier local
- Sérialisation/Désérialisation

---

## 🛠️ Technologies

| Technologie | Description |
|---|---|
| **Dart** | Langage de programmation principal |
| **JSON** | Format de persistance des données |
| **POO** | Programmation Orientée Objet pour une architecture propre |
| **Package `test`** | Framework pour les tests unitaires |
| **dart:io** | Gestion des entrées/sorties console |
| **dart:convert** | Sérialisation JSON |

---

## 🧪 Tests

Le projet inclut une suite de tests unitaires complète.

### Lancer les tests

```bash
dart test
```

### Lancer un test spécifique

```bash
dart test test/task_manager_test.dart
```

### Couvrir les tests (avec coverage)

```bash
dart pub global activate coverage
dart pub global run coverage:format_coverage --lcov --in=coverage --out=coverage/lcov.info
```

### Exemples de tests inclus

- ✅ Création d'une tâche
- ✅ Modification du statut d'une tâche
- ✅ Suppression d'une tâche
- ✅ Tri par priorité
- ✅ Tri par date limite
- ✅ Validation des données
- ✅ Persistance en JSON

---

## 📌 Exemples

### Exemple 1 : Créer et afficher une tâche

```dart
import 'package:task_manager_by_dart/models/task.dart';
import 'package:task_manager_by_dart/services/task_service.dart';

void main() {
  final taskService = TaskService();
  
  // Ajouter une tâche
  taskService.addTask(
    'Compléter le projet Dart',
    TaskPriority.high,
    DateTime(2024, 12, 31),
  );
  
  // Afficher toutes les tâches
  final tasks = taskService.getAllTasks();
  for (var task in tasks) {
    print(task);
  }
}
```

### Exemple 2 : Trier les tâches

```dart
// Trier par priorité
final sortedByPriority = taskService.sortByPriority();

// Trier par date limite
final sortedByDeadline = taskService.sortByDeadline();
```

### Exemple 3 : Rechercher une tâche

```dart
// Rechercher les tâches contenant "Dart"
final results = taskService.searchTasks('Dart');
```

---

## 📁 Structure du Projet

### Fichiers clés

- **`bin/main.dart`** - Application principale avec CLI
- **`lib/models/task.dart`** - Classe Task
- **`lib/services/task_service.dart`** - Logique métier
- **`lib/services/storage_service.dart`** - Persistance JSON
- **`lib/utils/validators.dart`** - Validation des données
- **`test/task_manager_test.dart`** - Tests unitaires
- **`pubspec.yaml`** - Configuration du projet

### Fichiers générés

- **`tasks.json`** - Base de données locale (créée automatiquement)
- **`.dart_tool/`** - Fichiers de build
- **`.packages`** - Dépendances

---

## 🤝 Contribution

Les contributions sont bienvenues ! Pour contribuer :

1. **Fork** le projet
2. Créer une branche pour votre fonctionnalité (`git checkout -b feature/AmazingFeature`)
3. Committer vos changements (`git commit -m 'Add AmazingFeature'`)
4. Pousser vers la branche (`git push origin feature/AmazingFeature`)
5. Ouvrir une **Pull Request**

### Directives de contribution

- Respecter le style de code Dart (dart format)
- Ajouter des tests pour les nouvelles fonctionnalités
- Mettre à jour la documentation
- Utiliser des messages de commit clairs et descriptifs

---

## 📊 Roadmap

Fonctionnalités planifiées pour les versions futures :

- [ ] Catégorisation des tâches
- [ ] Rappels par email
- [ ] Export en CSV
- [ ] Interface graphique (Flutter)
- [ ] Synchronisation cloud
- [ ] Mode collaboratif
- [ ] Notifications système

---

## 🐛 Signaler un bug

Pour signaler un bug :

1. Aller à l'onglet [Issues](https://github.com/olivierasolondraibe/task_manager_by_dart/issues)
2. Cliquer sur "New Issue"
3. Fournir une description détaillée
4. Ajouter des étapes pour reproduire le problème
5. Joindre des captures d'écran si possible

---

## 📝 Licence

Ce projet est sous licence **MIT**. Voir le fichier [LICENSE](LICENSE) pour plus de détails.

---

## 👨‍💻 Auteur

**Olivier Asolondraibe**
- GitHub: [@olivierasolondraibe](https://github.com/olivierasolondraibe)
- Email: [email@example.com]

---

## 🙏 Remerciements

- Communauté Dart
- Tous les contributeurs
- Inspiré par les meilleures pratiques de gestion de projet

---

## 📞 Support

Si vous avez des questions ou besoin d'aide :

1. Consultez la [documentation Dart](https://dart.dev/guides)
2. Ouvrez une issue sur GitHub
3. Contactez directement l'auteur

---

## 📈 Statistiques

- 📦 Langage principal : Dart
- 🧪 Tests : Inclus
- 📄 Format persistance : JSON
- ⚡ Performance : Optimisée pour CLI

---

**Dernière mise à jour** : 22 juillet 2026

*Faites un ⭐ si ce projet vous a été utile !*
