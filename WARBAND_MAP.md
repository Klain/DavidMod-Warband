# WARBAND_MAP.md

## Proyecto

Mod de Mount & Blade: Warband basado en Native usando Module System 1.171.

## Regla principal

No editar los `.txt` generados directamente salvo orden explícita.

Los cambios normales deben hacerse en los archivos `module_*.py` y luego compilar con:

```bat
build_module.bat

```

## Archivos principales

- `module_info.py`: ruta de exportación del mod.
- `module_troops.py`: tropas, héroes, compañeros, lores, unidades.
- `module_items.py`: armas, armaduras, caballos, comida y objetos.
- `module_factions.py`: facciones y relaciones base.
- `module_parties.py`: ciudades, castillos, aldeas y puntos del mapa.
- `module_party_templates.py`: grupos que aparecen en el mapa.
- `module_quests.py`: misiones.
- `module_dialogs.py`: diálogos.
- `module_game_menus.py`: menús y decisiones.
- `module_scripts.py`: lógica global del juego.
- `module_simple_triggers.py`: eventos periódicos.
- `module_triggers.py`: triggers generales.
- `module_mission_templates.py`: lógica de escenas y batallas.
- `module_constants.py`: constantes y slots.

## Archivos delicados

Tocar con cuidado:

- `module_scripts.py`
- `module_simple_triggers.py`
- `module_triggers.py`
- `module_mission_templates.py`
- `module_dialogs.py`
- `module_factions.py`
- `module_constants.py`

## Flujo de trabajo

1. Hacer cambios pequeños.
2. Tocar pocos archivos por vez.
3. Compilar con `build_module.bat`.
4. Probar en Warband.
5. Hacer commit si funciona.

## Para agentes IA

Antes de modificar código, leer:

- `AIDER_REPO_MAP.md`
- `WARBAND_MAP.md`
- `AGENTS.md`

Primero proponer plan. Luego editar solo si se aprueba.