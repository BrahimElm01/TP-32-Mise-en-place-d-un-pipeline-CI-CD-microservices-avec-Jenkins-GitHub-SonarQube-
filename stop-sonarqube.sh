#!/bin/bash

# Script pour arrêter SonarQube
# Usage: ./stop-sonarqube.sh

echo "Arrêt de SonarQube..."
docker compose -f sonarqube-compose.yml down

echo "SonarQube arrêté."
echo ""
echo "Pour supprimer les volumes (perte de données):"
echo "  docker compose -f sonarqube-compose.yml down -v"

