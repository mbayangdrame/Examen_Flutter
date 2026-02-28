#!/bin/bash
# WeatherApp - Script d'installation rapide
# Utilisez ce script pour configurer rapidement le projet

echo "🚀 WeatherApp - Script d'Installation Rapide"
echo "════════════════════════════════════════════════════════════════"

# Couleurs
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Étape 1: Vérifier Flutter
echo -e "${BLUE}1️⃣  Vérification Flutter...${NC}"
if command -v flutter &> /dev/null; then
    echo -e "${GREEN}✅ Flutter trouvé${NC}"
else
    echo -e "${RED}❌ Flutter non trouvé. Installez-le: https://flutter.dev${NC}"
    exit 1
fi

# Étape 2: Se placer dans le répertoire
echo -e "${BLUE}2️⃣  Navigation vers le projet...${NC}"
cd /Users/mac/StudioProjects/examen
echo -e "${GREEN}✅ Répertoire: $(pwd)${NC}"

# Étape 3: Installer les dépendances
echo -e "${BLUE}3️⃣  Installation des dépendances...${NC}"
flutter pub get
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Dépendances installées${NC}"
else
    echo -e "${RED}❌ Erreur lors de l'installation${NC}"
    exit 1
fi

# Étape 4: Générer les fichiers JSON
echo -e "${BLUE}4️⃣  Génération des fichiers JSON...${NC}"
flutter pub run build_runner build
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Fichiers JSON générés${NC}"
else
    echo -e "${YELLOW}⚠️  Erreur lors de la génération${NC}"
fi

# Étape 5: Vérifier la compilation
echo -e "${BLUE}5️⃣  Vérification de la compilation...${NC}"
flutter analyze
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Analyse réussie (0 erreurs)${NC}"
else
    echo -e "${YELLOW}⚠️  Quelques avertissements détectés${NC}"
fi

# Étape 6: Afficher les instructions suivantes
echo ""
echo -e "${GREEN}════════════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}✅ INSTALLATION RÉUSSIE!${NC}"
echo -e "${GREEN}════════════════════════════════════════════════════════════════${NC}"
echo ""
echo -e "${YELLOW}PROCHAINES ÉTAPES:${NC}"
echo ""
echo "1️⃣  CONFIGURER L'API:"
echo -e "   ${BLUE}Ouvrez lib/services/weather_service.dart${NC}"
echo -e "   ${BLUE}Remplacez 'a1b2c3d4e5f6g7h8i9j0k1l2m3n4o5p6'${NC}"
echo -e "   ${BLUE}Par votre clé API OpenWeatherMap${NC}"
echo ""
echo "2️⃣  LANCER L'APPLICATION:"
echo -e "   ${BLUE}flutter run${NC}"
echo ""
echo "3️⃣  TESTER L'APPLICATION:"
echo -e "   ${BLUE}Lire: TEST_GUIDE.md${NC}"
echo ""
echo "4️⃣  CONSULTER LA DOCUMENTATION:"
echo -e "   ${BLUE}Lire: README.md${NC}"
echo ""
echo -e "${YELLOW}RESSOURCES:${NC}"
echo "  📖 README.md - Guide principal"
echo "  📍 API_SETUP.md - Configuration API"
echo "  📚 GUIDE_UTILISATION.md - Guide complet"
echo "  🏗️  ARCHITECTURE.md - Architecture technique"
echo "  🧪 TEST_GUIDE.md - Guide de test"
echo "  📋 INDEX.md - Navigation documentation"
echo ""
echo -e "${GREEN}Bon développement! 🚀${NC}"
echo ""

