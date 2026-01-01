# Script PowerShell pour démarrer SonarQube avec Docker Compose
# Usage: .\start-sonarqube.ps1

Write-Host "Démarrage de SonarQube avec Docker Compose..." -ForegroundColor Green
docker compose -f sonarqube-compose.yml up -d

Write-Host "Attente du démarrage de SonarQube (cela peut prendre 1-2 minutes)..." -ForegroundColor Yellow
Start-Sleep -Seconds 10

Write-Host "Vérification des conteneurs..." -ForegroundColor Green
docker ps | Select-String sonarqube

Write-Host ""
Write-Host "SonarQube devrait être accessible sur http://localhost:9999" -ForegroundColor Cyan
Write-Host "Identifiants par défaut: admin / admin" -ForegroundColor Cyan
Write-Host ""
Write-Host "Pour arrêter SonarQube, exécutez:" -ForegroundColor Yellow
Write-Host "  docker compose -f sonarqube-compose.yml down" -ForegroundColor Yellow

