#!/bin/bash

# Script pour démarrer SonarQube avec Docker Compose
# Usage: ./start-sonarqube.sh

echo "Démarrage de SonarQube avec Docker Compose..."
docker compose -f sonarqube-compose.yml up -d

echo "Attente du démarrage de SonarQube (cela peut prendre 1-2 minutes)..."
sleep 10

echo "Vérification des conteneurs..."
docker ps | grep sonarqube

echo ""
echo "SonarQube devrait être accessible sur http://localhost:9999"
echo "Identifiants par défaut: admin / admin"
echo ""
echo "Pour arrêter SonarQube, exécutez:"
echo "  docker compose -f sonarqube-compose.yml down"

