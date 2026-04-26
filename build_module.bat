@echo off
set PYTHON2=C:\Python27\python.exe

%PYTHON2% process_init.py
%PYTHON2% process_global_variables.py
%PYTHON2% process_strings.py
%PYTHON2% process_skills.py
%PYTHON2% process_music.py
%PYTHON2% process_animations.py
%PYTHON2% process_meshes.py
%PYTHON2% process_sounds.py
%PYTHON2% process_skins.py
%PYTHON2% process_map_icons.py
%PYTHON2% process_factions.py
%PYTHON2% process_items.py
%PYTHON2% process_scenes.py
%PYTHON2% process_troops.py
%PYTHON2% process_particle_sys.py
%PYTHON2% process_scene_props.py
%PYTHON2% process_tableau_materials.py
%PYTHON2% process_presentations.py
%PYTHON2% process_party_tmps.py
%PYTHON2% process_parties.py
%PYTHON2% process_quests.py
%PYTHON2% process_info_pages.py
%PYTHON2% process_scripts.py
%PYTHON2% process_mission_tmps.py
%PYTHON2% process_game_menus.py
%PYTHON2% process_simple_triggers.py
%PYTHON2% process_dialogs.py
%PYTHON2% process_global_variables_unused.py
%PYTHON2% process_postfx.py

@del *.pyc
echo.
echo ______________________________
echo.
echo Script processing has ended.
echo Press any key to exit. . .
pause>nul