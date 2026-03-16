#!/bin/bash

# 🔍 Script para validar GitLens y GitHub Pull Requests and Issues setup

echo "🔍 VALIDANDO GITLENS Y GITHUB PULL REQUESTS AND ISSUES SETUP"
echo "============================================================"

# Verificar conexión a GitHub
echo "🌐 Verificando conexión a GitHub..."
if git remote -v | grep -q "origin.*github.com"; then
    echo "✅ Conexión a GitHub verificada"
    echo "📍 Repositorio: $(git remote get-url origin)"
else
    echo "❌ No estás conectado a GitHub"
    echo "Por favor, configura tu conexión con:"
    echo "git remote add origin https://github.com/gerchomorro-ctrl/gerchomorro-ctrl.git"
    exit 1
fi

# Verificar branches creadas
echo ""
echo "🌿 Verificando branches creadas..."
branches=(
    "feature/issue-1-steam-research"
    "feature/issue-2-public-server"
    "feature/issue-3-steam-license-fix"
    "feature/issue-4-netbird-vpn"
    "feature/issue-5-server-optimization"
)

for branch in "${branches[@]}"; do
    if git branch | grep -q "$branch"; then
        echo "✅ Branch $branch existe"
    else
        echo "❌ Branch $branch no encontrado"
    fi
done

# Verificar documentación creada
echo ""
echo "📋 Verificando documentación creada..."
docs=(
    "issues_documentation/issue-1-steam-research.md"
    "issues_documentation/issue-2-public-server.md"
    "issues_documentation/issue-3-steam-license.md"
    "issues_documentation/issue-4-netbird-vpn.md"
    "issues_documentation/issue-5-server-optimization.md"
)

for doc in "${docs[@]}"; do
    if [ -f "$doc" ]; then
        echo "✅ Documentación $doc creada"
    else
        echo "❌ Documentación $doc no encontrada"
    fi
done

# Verificar scripts creados
echo ""
echo "📜 Verificando scripts creados..."
scripts=(
    "CREAR_ISSUES_GITLENS.sh"
    "TRABAJAR_EN_PROJECT_ZOMBOID.sh"
    "validar_cambios.sh"
)

for script in "${scripts[@]}"; do
    if [ -f "$script" ]; then
        echo "✅ Script $script creado"
    else
        echo "❌ Script $script no encontrado"
    fi
done

# Verificar configuración de Git para GitLens
echo ""
echo "⚙️  Verificando configuración de Git para GitLens..."
if git config pull.rebase | grep -q "false"; then
    echo "✅ pull.rebase configurado correctamente"
else
    echo "⚠️  pull.rebase no está configurado"
fi

if git config merge.ff | grep -q "false"; then
    echo "✅ merge.ff configurado correctamente"
else
    echo "⚠️  merge.ff no está configurado"
fi

echo ""
echo "🎯 PASOS SIGUIENTES PARA USAR GITLENS"
echo "====================================="

echo ""
echo "1. 🚀 ABRIR VS CODE Y GITLENS"
echo "----------------------------"
echo "   - Abre VS Code"
echo "   - Asegúrate de tener GitLens instalado"
echo "   - Abre este directorio en VS Code"
echo "   - Verifica que GitLens esté activo en la barra lateral"

echo ""
echo "2. 🔗 CONECTAR A GITHUB"
echo "----------------------"
echo "   - En GitLens, busca la sección de GitHub"
echo "   - Conéctate a tu cuenta de GitHub"
echo "   - Verifica que el repositorio 'gerchomorro-ctrl/gerchomorro-ctrl' esté visible"

echo ""
echo "3. 📋 CREAR ISSUES EN GITHUB"
echo "---------------------------"
echo "   - Ve a la sección 'GitHub Issues' en GitLens"
echo "   - Haz clic en 'Create Issue'"
echo "   - Copia el contenido de cada archivo en 'issues_documentation/'"
echo "   - Asigna las etiquetas correspondientes:"
echo "     * Issue 1: research, steam-integration, critical"
echo "     * Issue 2: implementation, public-server, critical"
echo "     * Issue 3: bug-fix, steam-license, critical"
echo "     * Issue 4: implementation, networking, vpn"
echo "     * Issue 5: implementation, optimization, performance"

echo ""
echo "4. 🏗️  CREAR PROYECTO KANBAN"
echo "---------------------------"
echo "   - Ve a: https://github.com/gerchomorro-ctrl/gerchomorro-ctrl"
echo "   - Haz clic en 'Projects' → 'New Project'"
echo "   - Elige plantilla: 'Kanban'"
echo "   - Nombre: 'Project Zomboid Steam Integration'"
echo "   - Crea las columnas: Backlog, In Progress, Testing, Done"

echo ""
echo "5. 🔗 CONECTAR ISSUES AL PROYECTO"
echo "--------------------------------"
echo "   - En GitHub.com, ve a tu proyecto recién creado"
echo "   - Haz clic en 'Add items'"
echo "   - Selecciona los 5 issues que creaste"
echo "   - Arrástralos a la columna 'Backlog'"

echo ""
echo "6. 🎮 TRABAJAR EN PROJECT ZOMBOID"
echo "--------------------------------"
echo "   - Ejecuta: ./TRABAJAR_EN_PROJECT_ZOMBOID.sh"
echo "   - Esto creará un entorno de trabajo seguro"
echo "   - Abre 'project_zomboid_work/' en VS Code"
echo "   - Trabaja en las branches correspondientes a cada issue"

echo ""
echo "7. 📊 SEGUIMIENTO CON GITLENS"
echo "-----------------------------"
echo "   - En VS Code con GitLens:"
echo "   - Ve a la branch correspondiente al issue que estás trabajando"
echo "   - Realiza cambios y crea commits descriptivos"
echo "   - Usa GitLens para ver historial y comparar cambios"
echo "   - Actualiza el progreso en el tablero Kanban"

echo ""
echo "8. 🔄 VALIDACIÓN Y MERGE"
echo "-----------------------"
echo "   - Antes de cada merge:"
echo "   - Verifica que el issue esté completo"
echo "   - Realiza pruebas de backtesting"
echo "   - Actualiza el tablero a 'Testing'"
echo "   - Crea Pull Request desde GitLens"
echo "   - Revisa el código antes del merge"
echo "   - Merge a 'main' solo después de validación"

echo ""
echo "📍 URLS IMPORTANTES"
echo "==================="
echo "- Proyecto Kanban: https://github.com/gerchomorro-ctrl/gerchomorro-ctrl/projects"
echo "- Issues: https://github.com/gerchomorro-ctrl/gerchomorro-ctrl/issues"
echo "- Repositorio: https://github.com/gerchomorro-ctrl/gerchomorro-ctrl"
echo "- Project Zomboid: C:/Games/ProjectZomboid_v42.13.1"

echo ""
echo "🚨 RECOMENDACIONES CLAVE"
echo "======================="

echo ""
echo "🔒 Seguridad:"
echo "- Siempre trabaja en branches aislados"
echo "- Realiza copias de seguridad antes de modificar"
echo "- Valida cada cambio antes de aplicarlo"
echo "- Documenta todos los cambios realizados"

echo ""
echo "📊 Productividad con GitLens:"
echo "- Usa la vista de historial para entender cambios"
echo "- Compara versiones antes de merge"
echo "- Revisa el impacto de cada modificación"
echo "- Mantén commits descriptivos y pequeños"

echo ""
echo "🔄 Flujo de trabajo:"
echo "- Issue → Branch → Cambios → Validación → Merge → Testing"
echo "- No avances al siguiente issue hasta completar el actual"
echo "- Actualiza el tablero Kanban en tiempo real"
echo "- Comunica avances y bloqueos en los issues"

echo ""
echo "🎉 ¡TODO LISTO PARA COMENZAR!"
echo "============================="
echo "Tienes todo configurado para trabajar de forma profesional"
echo "usando GitLens y GitHub Pull Requests and Issues."
echo ""
echo "🚀 Comienza ahora con el Paso 1: Crear los issues en GitLens!"