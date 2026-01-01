# Script PowerShell pour arrêter SonarQube
# Usage: .\stop-sonarqube.ps1

Write-Host "Arrêt de SonarQube..." -ForegroundColor Yellow
docker compose -f sonarqube-compose.yml down

Write-Host "SonarQube arrêté." -ForegroundColor Green
Write-Host ""
Write-Host "Pour supprimer les volumes (perte de données):" -ForegroundColor Yellow
Write-Host "  docker compose -f sonarqube-compose.yml down -v" -ForegroundColor Yellow

