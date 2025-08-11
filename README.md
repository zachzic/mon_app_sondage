Bien sûr ! Voici un fichier `README.md` complet et bien structuré pour ton projet. Tu peux copier-coller ce contenu directement dans un fichier nommé `README.md` à la racine de ton projet Flutter.

---

# Mon App de Sondage en Flutter

Ceci est une application mobile Flutter simple qui permet aux utilisateurs de s'inscrire, de se connecter et de répondre à des sondages. Le projet est conçu comme un exemple pratique de gestion d'authentification et d'interaction avec des API REST gratuites.

## 🚀 Fonctionnalités

*   **Authentification des utilisateurs** : Écrans de connexion et d'inscription.
*   **Session sécurisée** : Utilisation de `flutter_secure_storage` pour stocker le token JWT de l'utilisateur.
*   **Liste de sondages** : Récupère et affiche une liste de sondages disponibles depuis une API externe.
*   **Vote sur un sondage** : Permet à l'utilisateur de sélectionner une option et de soumettre son vote (action simulée).
*   **Déconnexion** : Permet à l'utilisateur de terminer sa session en toute sécurité.

## 🛠️ APIs et Paquets Utilisés

### APIs
*   **[DummyJSON](https://dummyjson.com/)**: Utilisé pour :
    *   **L'authentification** (`/auth/login`) : Connexion des utilisateurs.
    *   **La création d'utilisateurs** (`/users/add`) : Inscription de nouveaux utilisateurs (simulation).
    *   **La récupération des sondages** : Le point de terminaison `/posts` est utilisé de manière créative où les articles (`posts`) servent de sondages. Le titre de l'article est la question et les `tags` sont les options de réponse.

> **Note importante** : DummyJSON est une API de test. La création d'un utilisateur est **simulée** et ne le sauvegarde pas. Vous ne pourrez pas vous connecter avec un compte que vous venez de créer. Pour tester la connexion, vous pouvez utiliser les identifiants d'un utilisateur existant de l'API (par ex : `kminchelle` / `0lelplR`). De même, le vote est simulé et n'est pas enregistré sur le serveur.

### Paquets Flutter
*   **[http](https://pub.dev/packages/http)**: Pour effectuer des requêtes HTTP vers les APIs.
*   **[flutter_secure_storage](https://pub.dev/packages/flutter_secure_storage)**: Pour stocker le token d'authentification de manière sécurisée sur l'appareil.

## 📱 Captures d'écran 

|              Écran de connexion              |               Écran d'inscription               |               apres connexion               |                 Liste des sondages                  |                     Page de vote                      |                    Après vote                     |
|:--------------------------------------------:|:-----------------------------------------------:|:-------------------------------------------:|:---------------------------------------------------:|:-----------------------------------------------------:|:-------------------------------------------------:|
| <img src="./captures/login.png" width="250"> | <img src="./captures/register.png" width="250"> | <img src="./captures/home.png" width="250"> |<img src="./captures/list_sondage.png" width="250"> | <img src="./captures/detail_sondage.png" width="250"> | <img src="./captures/apres_vote.png" width="250"> |
## ⚙️ Démarrage

Suivez ces instructions pour obtenir une copie du projet et le faire fonctionner sur votre machine locale.

### Prérequis

Assurez-vous d'avoir le **SDK Flutter** installé sur votre machine. Pour plus d'informations, consultez la [documentation officielle de Flutter](https://docs.flutter.dev/get-started/install).

### Installation

1.  **Clonez le dépôt** (ou téléchargez les fichiers dans un dossier) :
    ```sh
    git clone https://votre-lien-vers-le-depot.git
    cd mon_app_sondage
    ```

2.  **Installez les dépendances** :
    Exécutez la commande suivante depuis la racine du projet pour télécharger tous les paquets nécessaires.
    ```sh
    flutter pub get
    ```

3.  **Lancez l'application** :
    Connectez un appareil ou lancez un émulateur, puis exécutez :
    ```sh
    flutter run
    ```

## 📂 Structure du Projet

Voici un aperçu des fichiers clés du projet pour vous aider à naviguer dans le code :

```
lib/
├── main.dart             # Point d'entrée de l'application, gère la route initiale (Login ou Accueil)
├── login_page.dart       # Gère l'UI et la logique de la page de connexion
├── register_page.dart    # Gère l'UI et la logique de la page d'inscription
├── home_page.dart        # Page d'accueil après une connexion réussie
├── polls_list_page.dart  # Récupère et affiche la liste des sondages
└── poll_detail_page.dart # Affiche un sondage spécifique et gère le vote

pubspec.yaml              # Fichier de configuration du projet et des dépendances
```