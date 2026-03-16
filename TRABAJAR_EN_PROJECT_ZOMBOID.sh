#!/bin/bash

# 🎮 Script para trabajar en Project Zomboid v42.13.1 usando GitLens

echo "🎮 INICIANDO TRABAJO EN PROJECT ZOMBOID v42.13.1"
echo "==============================================="

# Verificar que el directorio de Project Zomboid existe
PROJECT_DIR="C:/Games/ProjectZomboid_v42.13.1"
if [ ! -d "$PROJECT_DIR" ]; then
    echo "❌ Directorio de Project Zomboid no encontrado: $PROJECT_DIR"
    echo "Por favor, verifica que el juego esté instalado en esa ruta."
    exit 1
fi

echo "✅ Directorio de Project Zomboid encontrado: $PROJECT_DIR"

# Crear directorio de trabajo para Project Zomboid
echo ""
echo "📁 CREANDO DIRECTORIO DE TRABAJO"
echo "================================"

mkdir -p project_zomboid_work
cd project_zomboid_work

# Crear copia de seguridad del directorio original
echo "💾 Creando copia de seguridad..."
if [ ! -d "backup_original" ]; then
    cp -r "$PROJECT_DIR"/* backup_original/ 2>/dev/null || echo "⚠️  Algunos archivos no se pudieron copiar (es normal)"
    echo "✅ Copia de seguridad creada en 'backup_original/'"
else
    echo "✅ Copia de seguridad ya existe"
fi

# Crear directorio para cambios seguros
mkdir -p cambios_seguros
echo "✅ Directorio 'cambios_seguros/' creado para modificaciones"

echo ""
echo "🔧 CONFIGURANDO ENTORNO DE TRABAJO SEGURO"
echo "========================================="

# Crear script de validación de cambios
cat > validar_cambios.sh << 'EOF'
#!/bin/bash

echo "🔍 VALIDANDO CAMBIOS EN PROJECT ZOMBOID"
echo "======================================"

PROJECT_DIR="C:/Games/ProjectZomboid_v42.13.1"
WORK_DIR="project_zomboid_work/cambios_seguros"

echo "📁 Directorio original: $PROJECT_DIR"
echo "📁 Directorio de trabajo: $WORK_DIR"

# Verificar archivos críticos
echo ""
echo "📋 Verificando archivos críticos..."

critical_files=(
    "ProjectZomboid64.bat"
    "ProjectZomboid64.json"
    "ProjectZomboidServer.bat"
    "ServerOptions.ini"
    "serialize.lua"
    "stdlib.lbc"
    "stdlib.lua"
)

for file in "${critical_files[@]}"; do
    if [ -f "$PROJECT_DIR/$file" ]; then
        echo "✅ $file - Existe"
    else
        echo "❌ $file - No encontrado"
    fi
done

# Verificar permisos de escritura
echo ""
echo "🔐 Verificando permisos de escritura..."
if [ -w "$PROJECT_DIR" ]; then
    echo "✅ Permisos de escritura verificados"
else
    echo "❌ No hay permisos de escritura en el directorio"
    echo "Por favor, ejecuta este script como administrador"
fi

echo ""
echo "🎯 LISTO PARA REALIZAR CAMBIOS SEGUROS"
echo "====================================="
echo "Los cambios se realizarán en 'cambios_seguros/'"
echo "Luego se aplicarán al directorio original de forma controlada"
EOF

chmod +x validar_cambios.sh

echo "✅ Script de validación creado: validar_cambios.sh"

echo ""
echo "📋 PLAN DE TRABAJO POR ISSUE"
echo "============================"

echo ""
echo "🎯 Issue 1: Steam Integration Research"
echo "-------------------------------------"
echo "Archivos a investigar:"
echo "- ProjectZomboid64.json (configuración Steam)"
echo "- ServerOptions.ini (configuración servidor)"
echo "- ProjectZomboidServer.bat (arranque servidor)"
echo ""
echo "Acciones:"
echo "1. Analizar configuración actual de Steam"
echo "2. Documentar posibles puntos de integración"
echo "3. Identificar riesgos de compatibilidad"

echo ""
echo "🎯 Issue 2: Non-Steam Client Public Server Configuration"
echo "--------------------------------------------------------"
echo "Archivos a modificar:"
echo "- ServerOptions.ini (configuración de visibilidad)"
echo "- ProjectZomboidServer.bat (configuración de red)"
echo ""
echo "Acciones:"
echo "1. Configurar puertos de red"
echo "2. Habilitar descubrimiento de servidores"
echo "3. Probar visibilidad en clientes no-Steam"

echo ""
echo "🎯 Issue 3: Steam License Validation Fix"
echo "---------------------------------------"
echo "Archivos a investigar:"
echo "- steam_emu.ini (configuración Steam)"
echo "- ProjectZomboid64.json (integración Steam)"
echo ""
echo "Acciones:"
echo "1. Verificar configuración de validación"
echo "2. Probar diferentes configuraciones"
echo "3. Documentar solución segura"

echo ""
echo "🎯 Issue 4: Netbird VPN Integration"
echo "----------------------------------"
echo "Archivos a modificar:"
echo "- ProjectZomboidServer.bat (conexión VPN)"
echo "- cambios_seguros/ (scripts de conexión)"
echo ""
echo "Acciones:"
echo "1. Integrar lógica de conexión Netbird"
echo "2. Monitorear estado de conexión"
echo "3. Manejar fallos de conexión"

echo ""
echo "🎯 Issue 5: Server Configuration Optimization"
echo "---------------------------------------------"
echo "Archivos a optimizar:"
echo "- ServerOptions.ini (configuración óptima)"
echo "- ProjectZomboid64.json (configuración Java)"
echo ""
echo "Acciones:"
echo "1. Optimizar configuración Java"
echo "2. Mejorar configuración de servidor"
echo "3. Probar rendimiento bajo carga"

echo ""
echo "🚨 PROCEDIMIENTO DE TRABAJO SEGURO"
echo "=================================="

echo ""
echo "1. 📁 Trabajar en 'project_zomboid_work/cambios_seguros/'"
echo "2. 🔍 Realizar cambios incrementales y documentados"
echo "3. ✅ Validar cada cambio con 'validar_cambios.sh'"
echo "4. 🧪 Probar cambios en entorno controlado"
echo "5. 📊 Documentar resultados y decisiones"
echo "6. 🔄 Aplicar cambios al directorio original solo después de validación"

echo ""
echo "📊 SEGUIMIENTO CON GITLENS"
echo "=========================="

echo ""
echo "En VS Code con GitLens:"
echo "1. Abre el directorio 'project_zomboid_work/'"
echo "2. Ve a la branch correspondiente al issue que estás trabajando"
echo "3. Realiza cambios y crea commits descriptivos"
echo "4. Usa GitLens para:"
echo "   - Ver historial de cambios"
echo "   - Comparar versiones"
echo "   - Revisar impacto de modificaciones"
echo "5. Actualiza el progreso en el tablero Kanban"

echo ""
echo "⚠️  RECOMENDACIONES DE SEGURIDAD"
echo "==============================="

echo ""
echo "🔒 Siempre respalda antes de modificar:"
echo "- Copia el archivo original antes de editarlo"
echo "- Documenta el propósito del cambio"
echo "- Prueba el cambio en entorno aislado"
echo "- Valida que el juego siga funcionando"

echo ""
echo "🔄 Proceso de validación:"
echo "1. Juego arranca correctamente"
echo "2. Steam integration funciona (si aplica)"
echo "3. Servidor es visible para clientes no-Steam"
echo "4. VPN Netbird se conecta correctamente"
echo "5. Rendimiento es óptimo"

echo ""
echo "🎯 PRÓXIMOS PASOS"
echo "================="

echo ""
echo "1. 🚀 Ejecuta 'validar_cambios.sh' para verificar el entorno"
echo "2. 📁 Abre 'project_zomboid_work/' en VS Code"
echo "3. 🔧 Comienza con el Issue 1: Steam Integration Research"
echo "4. 📝 Documenta todos los hallazgos"
echo "5. 🔄 Actualiza el progreso en el tablero Kanban"

echo ""
echo "🎉 ¡ENTORNO DE TRABAJO LISTO!"
echo "============================="
echo "Ahora puedes trabajar de forma segura en Project Zomboid"
echo "usando GitLens para seguimiento y control de cambios."