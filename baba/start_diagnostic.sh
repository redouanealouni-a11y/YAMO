#!/bin/bash

echo "🚀 Démarrage du diagnostic KOKO - Système Catégories"
echo "==============================================="

# Vérifier si un serveur PHP est déjà en cours
echo "📋 Vérification des serveurs en cours..."
PIDS=$(lsof -ti:8080 2>/dev/null || true)
if [ ! -z "$PIDS" ]; then
    echo "⚠️  Serveur déjà en cours sur port 8080 (PID: $PIDS)"
else
    echo "🔄 Démarrage du serveur PHP sur port 8080..."
    cd /workspace/KOKO
    php -S localhost:8080 > server.log 2>&1 &
    SERVER_PID=$!
    echo "✅ Serveur démarré (PID: $SERVER_PID)"
fi

# Attendre que le serveur soit prêt
echo "⏳ Attente du démarrage du serveur..."
sleep 3

# Test de base du serveur
echo "🧪 Test de connectivité du serveur..."
if curl -s -f http://localhost:8080 > /dev/null 2>&1; then
    echo "✅ Serveur accessible"
else
    echo "❌ Serveur non accessible - Vérifiez les logs"
    echo "📋 Logs du serveur:"
    cat server.log 2>/dev/null || echo "Aucun log disponible"
fi

echo ""
echo "🎯 Instructions pour les tests:"
echo "1. Ouvrez http://localhost:8080/diagnostic_koko_categories.html dans votre navigateur"
echo "2. Cliquez 'Charger Application KOKO'"
echo "3. Testez les fonctions avec la console (F12)"
echo ""
echo "📂 Fichiers de test disponibles:"
echo "   - diagnostic_koko_categories.html (Diagnostic interactif)"
echo "   - test_systeme_categories_complet.html (Tests complets)"
echo ""
echo "🔧 Pour arrêter le serveur:"
echo "   kill $SERVER_PID (ou lsof -ti:8080 | xargs kill)"
echo ""

# Afficher les logs en temps réel
echo "📊 Logs du serveur (Ctrl+C pour arrêter):"
tail -f server.log 2>/dev/null || echo "Serveur démarré, consultez les tests dans le navigateur"