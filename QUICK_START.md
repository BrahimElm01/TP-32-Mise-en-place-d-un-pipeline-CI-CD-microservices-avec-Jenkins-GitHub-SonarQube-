# Guide de démarrage rapide - TP 32

## Checklist de préparation

### 1. Outils installés
- [ ] JDK 17 (JAVA_HOME configuré)
- [ ] Maven
- [ ] Git
- [ ] Docker + Docker Compose
- [ ] Jenkins (installé et démarré)
- [ ] Ngrok (compte créé, authtoken configuré)

### 2. Configuration SonarQube

```bash
# Démarrer SonarQube
docker compose -f sonarqube-compose.yml up -d

# Attendre 1-2 minutes, puis accéder à http://localhost:9999
# Login: admin / admin (changer le mot de passe)
```

**Actions dans SonarQube :**
1. Créer projet `car` (project key: `car`)
2. Créer projet `client` (project key: `client`)
3. Générer un token pour chaque projet
4. Noter les tokens (ils ne seront plus visibles après)

### 3. Configuration Jenkins

**Plugins requis :**
- GitHub plugin
- SonarQube Scanner plugin
- Pipeline plugin

**Configuration Tools (Manage Jenkins → Tools) :**
- Maven : nommé `maven`
- SonarQube Scanner : installé

**Configuration System (Manage Jenkins → System) :**
- SonarQube servers :
  - `SonarQube-Car` → URL: `http://localhost:9999`, Token: [token car]
  - `SonarQube-Client` → URL: `http://localhost:9999`, Token: [token client]

### 4. Configuration Ngrok

```bash
# Configurer l'authtoken
ngrok config add-authtoken <VOTRE_TOKEN>

# Lancer le tunnel (dans un terminal séparé)
ngrok http http://localhost:8080

# Noter l'URL publique (ex: https://xxxx.ngrok-free.app)
```

### 5. Configuration GitHub Webhook

1. Aller dans le dépôt GitHub → Settings → Webhooks
2. Add webhook
3. Payload URL: `https://<URL_NGROK>/github-webhook/`
4. Content type: `application/json`
5. Events: "Just the push event"
6. Activer

### 6. Création du job Jenkins

1. Nouveau Item → Pipeline
2. Nom: `cicd-microservices`
3. GitHub project: `https://github.com/lachgar/jenkins2.git`
4. Build Triggers: ✅ GitHub hook trigger for GITScm polling
5. Pipeline → Definition: Pipeline script
6. Coller le contenu de `Jenkinsfile.windows` (Windows) ou `Jenkinsfile` (Linux/Mac)
7. Save

### 7. Test

1. Dans Jenkins : Build Now
2. Vérifier la console output
3. Vérifier SonarQube (analyses car et client)
4. Vérifier Docker (`docker ps`)
5. Faire un push test sur GitHub
6. Vérifier que Jenkins se déclenche automatiquement

## Commandes utiles

### SonarQube
```bash
# Démarrer
docker compose -f sonarqube-compose.yml up -d

# Arrêter
docker compose -f sonarqube-compose.yml down

# Voir les logs
docker compose -f sonarqube-compose.yml logs -f

# Vérifier les conteneurs
docker ps | grep sonarqube
```

### Jenkins
```bash
# Windows (service)
# Démarrer/arrêter via Services.msc ou:
net start Jenkins
net stop Jenkins

# Linux/Mac
sudo systemctl start jenkins
sudo systemctl stop jenkins
```

### Ngrok
```bash
# Lancer le tunnel
ngrok http http://localhost:8080

# Voir les requêtes
# Ouvrir http://localhost:4040 dans le navigateur
```

## Dépannage rapide

| Problème | Solution |
|----------|----------|
| Jenkins ne démarre pas | Vérifier le port (8080 par défaut), changer si occupé |
| SonarQube inaccessible | Vérifier `docker ps`, attendre 1-2 min après démarrage |
| Analyse SonarQube échoue | Vérifier que le nom dans `withSonarQubeEnv()` correspond à celui dans Jenkins System |
| Webhook GitHub failed | Vérifier l'URL Ngrok, mettre à jour si changée |
| Docker Compose échoue | Vérifier que Jenkins a accès à Docker (permissions) |
| Maven not found | Vérifier que l'installation Maven est nommée `maven` dans Jenkins Tools |

## URLs importantes

- Jenkins : http://localhost:8080
- SonarQube : http://localhost:9999
- Ngrok Dashboard : http://localhost:4040
- GitHub Dépôt : https://github.com/lachgar/jenkins2.git

