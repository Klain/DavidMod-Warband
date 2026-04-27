# Module Editor Guide: `module_troops.py`

> Alcance de esta primera versión: **solo `module_troops.py`** y sus dependencias directas más comunes.

## 0) Qué es este archivo y para qué sirve

`module_troops.py` define el catálogo de tropas del mod: unidades normales, héroes y NPCs especiales. El propio archivo documenta la estructura de cada entrada y declara funciones auxiliares para proficiencias (`wp`, `wpe`, `wpex`, `wp_melee`).

En Warband, una **troop** es una entidad de personaje que el motor puede usar como:

- soldado reclutable / mejorable,
- bandido o unidad de facción,
- héroe único (compañero, lord, rey, NPC de taberna, etc.),
- “plantilla viva” para escenas, menús y diálogos.

### Tipos de tropas que ya existen aquí (ejemplos reales)

- **Reclutas / línea regular de facción**: `swadian_recruit`, `vaegir_recruit` (y sus ramas). 
- **Soldados mercenarios**: `watchman`, `mercenary_swordsman`, `hired_blade`.
- **Bandidos / fuera de la ley**: `looter`, `mountain_bandit`, `sea_raider`, etc.
- **Compañeros (héroes jugables)**: `npc1` (Borcha) hasta `npc16`.
- **Reyes y lores**: `kingdom_1_lord` (Harlaus) y luego nobles `knight_X_Y`.
- **NPCs especiales**: ransom brokers, taberneros viajeros, minstrels, entrenadores, etc.

---

## 1) Estructura de una entrada de troop (campo por campo)

La estructura base está documentada en el encabezado del archivo y se ve así:

```python
["id", "singular_name", "plural_name", flags, scene, reserved, faction, inventory, attributes, proficiencies, skills, face1, face2]
```

### Campo 1: `id` interno
- Ejemplo: `"swadian_recruit"`.
- El prefijo `trp_` se agrega automáticamente al compilar (se usa como `trp_swadian_recruit` en otros archivos).
- **Seguro de cambiar:** solo en contenido nuevo sin referencias externas.
- **Delicado:** cambiar IDs existentes rompe referencias cruzadas.

### Campo 2: `singular_name`
- Nombre visible singular.
- Ejemplo: `"Swadian Recluta Test"` (en este repo está así ahora).
- **Seguro:** sí, normalmente.

### Campo 3: `plural_name`
- Nombre visible en plural.
- Ejemplo: `"Swadian Recruits Test"`.
- **Seguro:** sí, normalmente.

### Campo 4: `flags`
- Banderas de comportamiento/equipamiento (ej. `tf_hero`, `tf_mounted`, `tf_female`, `tf_guarantee_*`, `tf_randomize_face`, etc.).
- **Seguro:** ajustar garantías de equipo suele ser razonable.
- **Delicado:** tocar `tf_hero`, `tf_unmoveable_in_party_window`, `tf_is_merchant`, etc. cambia lógica de juego/UI.

### Campo 5: `scene`
- Para héroes puede contener escena + `entry(n)` (ej. entrenadores, zendar).
- Para tropas normales suele ser `0` o `no_scene`.
- **Seguro:** en héroes de escena concreta, si sabes dónde deben aparecer.
- **Delicado:** valor incorrecto => NPC ausente o mal posicionado.

### Campo 6: `reserved`
- Casi siempre `reserved` o `0`.
- **Seguro:** no tocar salvo que tengas motivo claro.

### Campo 7: `faction`
- Facción de la tropa (`fac_kingdom_1`, `fac_outlaws`, `fac_commoners`, etc.).
- **Seguro:** mover unidades nuevas entre facciones, si también ajustas sistemas relacionados.
- **Delicado:** mover unidades existentes puede alterar spawns, reclutamiento y diplomacia indirectamente.

### Campo 8: `inventory`
- Lista de ítems posibles (`itm_*`). El juego equipa aleatoriamente dentro de esa lista (con matices por flags de garantía).
- **Seguro:** sí, para balance/equipamiento.
- **Delicado:** usar ítems no existentes rompe compilación.

### Campo 9: `attributes`
- Mezcla de `str_X|agi_X|int_X|cha_X|level(N)`.
- **Seguro:** sí, con balance.
- **Delicado:** subir mucho `level`/atributos impacta costo de mejora, salario y dificultad.

### Campo 10: `proficiencies`
- Puede usarse `wp(XX)` o desglose completo `wp_one_handed(...) | ...`.
- **Seguro:** sí.
- **Delicado:** valores extremos desbalancean combate.

### Campo 11: `skills`
- Máscara de `knows_*`.
- **Seguro:** sí en tropas normales.
- **Delicado:** en héroes (companions/lords) puede afectar IA estratégica y utilidades de grupo.

### Campo 12 y 13: `face1`, `face2`
- Héroes: normalmente un face code fijo.
- Tropas normales: rango entre dos face codes para aleatoriedad.
- **Seguro:** en tropas genéricas (con criterio visual).
- **Delicado:** en héroes, cambia identidad visual estable.

---

## 2) Propiedades importantes (checklist rápido de edición)

### ID interno
No renombrar tropas existentes si ya están usadas en otros `module_*.py`.

### Nombre visible / plural
Cambios seguros para texto mostrado.

### Flags
Si una unidad debe salir montada casi siempre, usa `tf_mounted` + `tf_guarantee_horse`.

### Facción
Debe existir en `module_factions.py`; si inventas una facción nueva, no basta con cambiar esto.

### Inventario
Los ítems vienen de `module_items.py` (ID `itm_*`).

### Atributos
`level(N)` es clave: influye en progresión/coste de upgrade (ver scripts de coste/XP de mejora).

### Skills
Controlan supervivencia y rol (daño, movilidad, soporte, liderazgo, etc.).

### Proficiencias
Más fino para “sensación” de combate que atributos en muchas unidades.

### Face codes
Útil para identidad cultural/visual; en tropas no héroe conviene mantener variación (`face1`,`face2`).

### Nivel
Va embebido en el campo de atributos con `level(N)`.

### Upgrades
No van dentro de cada entrada: se definen más abajo en el mismo archivo con `upgrade()` / `upgrade2()`.

---

## 3) Ejemplos reales útiles (tomados del repo)

### A) Tropa básica de facción
`swadian_recruit` define ID, nombres, flags, facción, inventario, stats y faces.

### B) Héroe compañero
`npc1` (Borcha) tiene `tf_hero`, inventario inicial, atributos propios, skills personalizadas y face fijo.

### C) Bandido
`looter` usa `fac_outlaws`, sin rasgos de héroe, con equipo pobre y nivel bajo.

### D) Rey/lord especial
`kingdom_1_lord` está como héroe con equipamiento y stats altos.

---

## 4) Relaciones con otros archivos (cuando `module_troops.py` no basta)

> Regla práctica: editar una tropa existente para “retoque de stats/equipo” suele ser local. Crear contenido nuevo casi siempre exige tocar varios sistemas.

### `module_items.py`
- Si el inventario usa `itm_*` nuevos o modificados, debes revisar/crear esos ítems.

### `module_factions.py`
- Si asignas una tropa a facción nueva o ajustas ecosistema político/base de facciones.

### `module_party_templates.py`
- Define qué tropas salen en plantillas de parties del mapa (`kingdom_X_reinforcements_*`, bandidos, etc.).
- Si creas tropa nueva y quieres que aparezca en mundo, normalmente la agregas aquí.

### `module_parties.py`
- Define parties estáticas (pueblos/ciudades/castillos y otras parties en mapa).
- **Probable**: no siempre necesitas tocarlo para tropas nuevas, porque mucho se puebla vía scripts/plantillas, pero sí aplica si quieres parties concretas con stacks concretos.

### `module_dialogs.py`
- Companions/héroes/lords tienen diálogo con referencias de rangos (`companions_begin/end`, `trp_npc1`...).
- Si añades héroes nuevos, casi seguro hay trabajo aquí.

### `module_scripts.py`
- Lógica dura: reclutamiento de voluntarios, slots de cultura/facción, upgrades, inicialización de NPCs, economía, etc.
- Si tu tropa debe entrar en sistemas globales, aquí suele estar la parte crítica.

### `module_game_menus.py`
- Menús de reclutamiento (`recruit_volunteers`), contratación en tabernas, etc.
- Si cambias flujo de recluta desde menús, hay que tocarlo.

### `module_constants.py`
- Slots y rangos usados por scripts (facciones, centros, ocupaciones de tropas, etc.).
- Si agregas nuevos tipos/sistemas, puede requerir nuevas constantes.

---

## 5) Casos prácticos (qué tocar en cada caso)

## 5.1 Cambiar estadísticas de una tropa existente
1. Editar atributos/skills/proficiencias en `module_troops.py`.
2. Revisar balance de upgrade (coste/XP) en scripts si el cambio es grande.
3. Compilar y testear.

## 5.2 Cambiar equipo de una tropa
1. Editar lista `inventory` en `module_troops.py`.
2. Verificar que cada `itm_*` exista en `module_items.py`.
3. Ajustar flags `tf_guarantee_*` si quieres asegurar tipo de equipo.

## 5.3 Añadir una tropa nueva simple
1. Crear nueva entrada en `troops`.
2. (Opcional) enganchar upgrade con `upgrade`/`upgrade2`.
3. Si debe aparecer en mundo/reclutamiento: party templates/scripts/menús.

## 5.4 Añadir rama de evolución nueva
1. Definir tropas nuevas.
2. Añadir cadena de `upgrade()`/`upgrade2()` al final de `module_troops.py`.
3. Revisar presencia real en reclutamiento/plantillas para que el jugador la vea.

## 5.5 Añadir bandido nuevo que aparezca en mapa
1. Tropa en `module_troops.py` (facción normalmente `fac_outlaws` o específica).
2. Plantillas en `module_party_templates.py` para spawn/mapa.
3. **Probable**: ajustes de scripts de spawn/comportamiento según diseño del mod.

## 5.6 Añadir compañero o héroe
1. Nueva entrada hero en `module_troops.py`.
2. `module_dialogs.py` para conversación/reclutamiento.
3. `module_scripts.py` y constantes/rangos si debe integrarse en sistemas de companions.

## 5.7 Añadir lord
1. Tropa hero en `module_troops.py`.
2. Integración fuerte en `module_scripts.py` (inicialización, política, parties).
3. Posibles ajustes en diálogos y slots.

## 5.8 Añadir facción nueva con tropas propias
1. Nueva facción en `module_factions.py`.
2. Líneas de tropas en `module_troops.py`.
3. Plantillas de refuerzo y/o reclutamiento en `module_party_templates.py` + scripts.
4. Ajustes de constantes/slots y lógica política.
5. **Probable**: es un cambio de múltiples sistemas, no solo tropas.

---

## 6) Árbol de evolución: dónde se define exactamente

En este repo, el árbol de evolución **sí está en `module_troops.py`** al final del archivo, con llamadas explícitas:

- `upgrade(troops,"swadian_recruit","swadian_militia")`
- `upgrade2(troops,"swadian_militia","swadian_footman","swadian_skirmisher")`
- ... y así sucesivamente para facciones, bandidos, mujeres, manhunters, etc.

También hay dependencia de scripts para coste y XP de mejora (`game_get_upgrade_xp`, `game_get_upgrade_cost` en `module_scripts.py`).

Resumen práctico:
- **Conexión de quién evoluciona a quién:** `module_troops.py`.
- **Economía/fórmula de mejora:** `module_scripts.py`.

---

## 7) Riesgos habituales al editar tropas

## 7.1 Cambiar IDs
Riesgo alto: rompe referencias (`trp_*`) en scripts, diálogos, templates y menús.

## 7.2 Cambiar orden de tropas
El archivo avisa que las tropas “hardwired” iniciales no deben reordenarse.

## 7.3 Partidas guardadas
**Probable**: cambios estructurales (IDs, orden, rangos) pueden desalinear saves; los cambios de balance/equipo suelen ser menos peligrosos, pero no garantizado.

## 7.4 Referencias cruzadas
Troops están conectadas a facciones, diálogos, scripts, plantillas de party y slots.

## 7.5 Compilación
Si usas IDs inexistentes (`itm_*`, `fac_*`, `trp_*`) la compilación falla.

## 7.6 Localización / idiomas
Nombres en `module_troops.py` impactan el texto visible; si tienes pipeline de traducción externa, revisarlo.

---

## 8) Flujo recomendado (edición segura)

1. Haz cambio mínimo en `module_troops.py`.
2. Verifica referencias cruzadas (facción, items, diálogos, scripts, templates).
3. Compila.
4. Prueba en partida (idealmente nueva para cambios estructurales).

Comando de compilación del proyecto:

```bat
build_module.bat
```

---

## 9) Notas de verificación de esta guía

- Esta guía se apoya en ejemplos **reales** encontrados en el repo.
- Donde no hay certeza total sin trazar toda la lógica completa, está marcado como **probable**.
- No se asumieron sistemas no verificables fuera de los archivos revisados.
