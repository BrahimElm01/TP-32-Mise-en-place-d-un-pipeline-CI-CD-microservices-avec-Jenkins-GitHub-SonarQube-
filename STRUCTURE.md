# Structure du projet TP 32

## Fichiers créés

### Documentation
- **README.md** : Documentation complète du TP avec toutes les étapes détaillées
- **QUICK_START.md** : Guide de démarrage rapide avec checklist
- **STRUCTURE.md** : Ce fichier - description de la structure

### Configuration
- **sonarqube-compose.yml** : Configuration Docker Compose pour SonarQube + PostgreSQL
- **Jenkinsfile** : Script de pipeline Jenkins pour Linux/Mac (utilise `sh`)
- **Jenkinsfile.windows** : Script de pipeline Jenkins pour Windows (utilise `bat`)
- **.gitignore** : Fichiers à ignorer dans Git

### Scripts d'aide
- **start-sonarqube.sh** : Script bash pour démarrer SonarQube
- **start-sonarqube.ps1** : Script PowerShell pour démarrer SonarQube
- **stop-sonarqube.sh** : Script bash pour arrêter SonarQube
- **stop-sonarqube.ps1** : Script PowerShell pour arrêter SonarQube

## Utilisation

### 1. Démarrer SonarQube

**Linux/Mac :**
```bash
chmod +x start-sonarqube.sh
./start-sonarqube.sh
```

**Windows :**
```powershell
.\start-sonarqube.ps1
```

Ou directement :
```bash
docker compose -f sonarqube-compose.yml up -d
```

### 2. Configurer Jenkins

1. Installer les plugins requis (GitHub, SonarQube Scanner, Pipeline)
2. Configurer Maven (nommé `maven`)
3. Configurer SonarQube servers dans System
4. Créer le job Pipeline
5. Copier le contenu de `Jenkinsfile.windows` (Windows) ou `Jenkinsfile` (Linux/Mac)

### 3. Configurer Ngrok

```bash
ngrok config add-authtoken <TOKEN>
ngrok http http://localhost:8080
```

### 4. Configurer GitHub Webhook

URL : `https://<URL_NGROK>/github-webhook/`

## Architecture du pipeline

```
┌─────────────────┐
│  GitHub Push    │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  Ngrok Tunnel   │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  Jenkins Webhook│
└────────┬────────┘
         │
         ▼
┌─────────────────────────────────────┐
│  Pipeline Jenkins                   │
│  ┌───────────────────────────────┐  │
│  │ 1. Clone Repository           │  │
│  └───────────────────────────────┘  │
│  ┌───────────────────────────────┐  │
│  │ 2. Build & SonarQube Analysis │  │
│  │    ├─ Car Service (parallel)  │  │
│  │    ├─ Client Service (parallel)│ │
│  │    ├─ Gateway Service         │  │
│  │    └─ Eureka Server           │  │
│  └───────────────────────────────┘  │
│  ┌───────────────────────────────┐  │
│  │ 3. Docker Compose Deploy      │  │
│  └───────────────────────────────┘  │
└─────────────────────────────────────┘
         │
         ├─────────────────┐
         ▼                 ▼
┌──────────────┐   ┌──────────────┐
│  SonarQube   │   │  Docker      │
│  (Analysis)  │   │  (Deploy)    │
└──────────────┘   └──────────────┘
```

## Microservices

Le dépôt GitHub contient 4 microservices :
- **car** : Service Car (analysé par SonarQube)
- **client** : Service Client (analysé par SonarQube)
- **gateway** : Service Gateway (compilé uniquement)
- **server_eureka** : Serveur Eureka (compilé uniquement)
- **deploy** : Dossier contenant le docker-compose.yml pour le déploiement

## Prochaines étapes

1. Cloner le dépôt GitHub : `git clone https://github.com/lachgar/jenkins2.git`
2. Suivre les étapes du README.md
3. Utiliser QUICK_START.md pour une référence rapide
4. Tester le pipeline avec un push GitHub

## Notes importantes

- Les tokens SonarQube doivent être générés dans l'interface SonarQube
- L'URL Ngrok change à chaque redémarrage (plan gratuit)
- Jenkins doit avoir accès à Docker pour le stage Docker Compose
- Le nom de l'installation Maven dans Jenkins doit être exactement `maven`

