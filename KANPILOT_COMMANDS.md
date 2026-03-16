# 🚀 Comandos para Kanpilot - Creación de Issues y Tablero

## 📋 Instrucciones de Uso

Abre la extensión Kanpilot en VS Code y ejecuta estos comandos en orden:

### Paso 1: Conectar a GitHub
1. Abre Kanpilot en VS Code
2. Conéctate a tu cuenta de GitHub
3. Selecciona el repositorio: `gerchomorro-ctrl/gerchomorro-ctrl`

### Paso 2: Crear Issues (Ejecuta en orden)

#### Issue 1: Steam Integration Research & Analysis
```
/github create issue "Steam Integration Research & Analysis" --body "
## 🎯 Objective
Research and analyze proper Steam integration methods to enable public server visibility without breaking Steam license validation.

## 📋 Tasks
- [ ] Research Steam API requirements for public server visibility
- [ ] Analyze official Steam server connection protocols
- [ ] Document Steam Workshop integration requirements
- [ ] Identify Steam license validation requirements
- [ ] Research steam_emu.ini configuration best practices
- [ ] Document findings and create implementation plan

## 🔍 Research Areas
1. **Steam Public Server Requirements**
   - What Steam API calls are needed for public server listing?
   - How do official Steam servers register for public visibility?
   - What are the requirements for Steam Workshop integration?

2. **License Validation**
   - How to enable Steam integration without breaking license validation?
   - What steam_emu.ini settings are safe for license validation?
   - How to test Steam license validation during development?

3. **Server Visibility**
   - What configuration makes servers appear in public server lists?
   - How do non-Steam clients discover Steam-enabled servers?
   - What port and network requirements exist?

## 🚨 Critical Requirements
- Game must start through Steam without license errors
- Server must appear in public server lists for non-Steam clients
- Steam Workshop integration must work properly
- No breaking changes to existing functionality

## 📚 Resources Needed
- Steamworks documentation
- Project Zomboid server configuration examples
- Steam API integration guides

## ⚠️ Notes
This is a critical research phase to avoid the previous issues where Steam integration broke license validation. All changes must be tested incrementally.
" --labels "research,steam-integration,critical"
```

#### Issue 2: Non-Steam Client Public Server Configuration
```
/github create issue "Non-Steam Client Public Server Configuration" --body "
## 🎯 Objective
Configure server to appear in public server lists for non-Steam clients.

## 📋 Tasks
- [ ] Research port forwarding requirements
- [ ] Configure server visibility settings
- [ ] Test server listing in non-Steam client
- [ ] Optimize server discovery protocols

## 🚨 Critical Requirements
- Server must appear in public server lists
- Non-Steam clients must be able to discover and connect
- No interference with Steam integration
- Maintain server performance and stability
" --labels "implementation,public-server,critical"
```

#### Issue 3: Steam License Validation Fix
```
/github create issue "Steam License Validation Fix" --body "
## 🎯 Objective
Ensure game can start through Steam without license errors.

## 📋 Tasks
- [ ] Test Steam integration settings
- [ ] Verify steam_emu.ini configuration
- [ ] Fix any license validation blockers
- [ ] Validate Steam Workshop functionality

## 🚨 Critical Requirements
- Game must start through Steam without 'no license' errors
- Steam Workshop must work properly
- No breaking changes to existing functionality
- Maintain compatibility with non-Steam clients
" --labels "bug-fix,steam-license,critical"
```

#### Issue 4: Netbird VPN Integration
```
/github create issue "Netbird VPN Integration" --body "
## 🎯 Objective
Add Netbird connection to server startup for secure networking.

## 📋 Tasks
- [ ] Integrate Netbird connection logic
- [ ] Add connection status monitoring
- [ ] Test VPN connectivity
- [ ] Optimize connection timing

## 🚨 Critical Requirements
- Netbird connection must establish before server startup
- Connection status must be monitored
- Server must handle connection failures gracefully
- No interference with Steam integration
" --labels "implementation,networking,vpn"
```

#### Issue 5: Server Configuration Optimization
```
/github create issue "Server Configuration Optimization" --body "
## 🎯 Objective
Optimize server settings for public listing and performance.

## 📋 Tasks
- [ ] Configure ServerOptions.ini for public servers
- [ ] Optimize Java settings for stability
- [ ] Set up proper server naming and descriptions
- [ ] Test server performance under load

## 🚨 Critical Requirements
- Server must be optimized for public listing
- Java settings must ensure stability
- Server naming must be clear and descriptive
- Performance must handle multiple concurrent players
" --labels "implementation,optimization,performance"
```

### Paso 3: Crear el Tablero de Proyectos

```
/github create project "Project Zomboid Steam Integration" --template "Kanban"
```

### Paso 4: Configurar Columnas del Tablero

```
/github add column "Backlog" to project "Project Zomboid Steam Integration"
/github add column "In Progress" to project "Project Zomboid Steam Integration"
/github add column "Testing" to project "Project Zomboid Steam Integration"
/github add column "Done" to project "Project Zomboid Steam Integration"
```

### Paso 5: Agregar Issues al Tablero

```
/github add item "Steam Integration Research & Analysis" to project "Project Zomboid Steam Integration"
/github add item "Non-Steam Client Public Server Configuration" to project "Project Zomboid Steam Integration"
/github add item "Steam License Validation Fix" to project "Project Zomboid Steam Integration"
/github add item "Netbird VPN Integration" to project "Project Zomboid Steam Integration"
/github add item "Server Configuration Optimization" to project "Project Zomboid Steam Integration"
```

### Paso 6: Mover Issues al Backlog

```
/github move "Steam Integration Research & Analysis" to column "Backlog"
/github move "Non-Steam Client Public Server Configuration" to column "Backlog"
/github move "Steam License Validation Fix" to column "Backlog"
/github move "Netbird VPN Integration" to column "Backlog"
/github move "Server Configuration Optimization" to column "Backlog"
```

### Paso 7: Crear Etiquetas (si no existen)

```
/github create label "research" --color "007acc"
/github create label "implementation" --color "22863a"
/github create label "bug-fix" --color "d73a49"
/github create label "steam-integration" --color "6f42c1"
/github create label "public-server" --color "f66a0a"
/github create label "steam-license" --color "ffd33d"
/github create label "networking" --color "009688"
/github create label "vpn" --color "e96477"
/github create label "optimization" --color "6a737d"
/github create label "performance" --color "8250df"
/github create label "critical" --color "ff0000"
```

## 🎯 Resultado Esperado

Después de ejecutar estos comandos, deberías tener:

✅ **5 Issues creados** con descripciones detalladas
✅ **Tablero Kanban** con 4 columnas (Backlog, In Progress, Testing, Done)
✅ **Issues organizados** en el backlog listos para comenzar
✅ **Etiquetas configuradas** para fácil identificación
✅ **Proyecto GitHub** listo para el seguimiento

## 📊 Seguimiento del Progreso

Una vez creado el tablero, puedes:

1. **Mover issues** entre columnas según avances
2. **Actualizar tareas** en cada issue
3. **Comentar** en issues para documentar decisiones
4. **Crear branches** para cada fase de implementación
5. **Hacer pull requests** para cada cambio

## 🚀 Próximos Pasos

1. **Ejecuta estos comandos** en Kanpilot
2. **Verifica el tablero** en GitHub Projects
3. **Comienza con Issue 1** - Investigación de Integración Steam
4. **Actualiza el progreso** en tiempo real
5. **Crea branches** para cada fase de implementación

¡Listo para comenzar el desarrollo sistemático! 🎯