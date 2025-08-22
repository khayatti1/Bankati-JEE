# Bankati-JEE

##  Description
**Bankati-JEE** est une application Java développée avec **Spring Boot**, conçue pour gérer les opérations bancaires au sein d'une architecture MVC.  
Elle permet de gérer les clients, les comptes bancaires et les opérations (dépôts, retraits, virements), avec deux profils utilisateurs : Client et Administrateur.

## Fonctionnalités principales
- **Authentification sécurisée** : gestion des accès pour les clients et les administrateurs.
- **Gestion des clients** : ajouter, modifier, supprimer et consulter les informations des clients.
- **Gestion des comptes bancaires** : création, modification et consultation des comptes.
- **Opérations bancaires** : dépôts, retraits et virements entre comptes.
- **Historique des opérations** : consultation des transactions effectuées.
- **Interface utilisateur** : pages JSP avec Bootstrap pour une expérience utilisateur fluide.

## Architecture & Technologies
- **Langage** : Java (100 %)
- **Framework** : Spring Boot
- **Base de données** : MySQL (configuration dans `application.properties`)
- **Structure** :
  - `src/` → code source principal
  - `pom.xml` → fichier de configuration Maven
  - `.gitignore` → fichiers à ignorer pour le versionnement

## Installation
1. Clonez ou téléchargez le projet :
    ```bash
    git clone https://github.com/khayatti1/Bankati-JEE.git
    ```
2. Accédez au répertoire du projet :
    ```bash
    cd Bankati-JEE
    ```
3. Compilez le projet avec Maven :
    ```bash
    mvn clean install
    ```
4. Configurez votre base de données dans le fichier `application.properties` :
    ```properties
    spring.datasource.url=jdbc:mysql://localhost:3306/bankati_db
    spring.datasource.username=your_mysql_user
    spring.datasource.password=your_mysql_password
    ```
5. Lancez l'application :
    ```bash
    mvn spring-boot:run
    ```

## Utilisation
- Connectez-vous avec les identifiants d’un client ou d’un administrateur.
- Effectuez des opérations CRUD sur les clients et les comptes.
- Réalisez des dépôts, retraits et virements selon votre profil.
- Consultez l’historique des opérations bancaires via l’interface web.
