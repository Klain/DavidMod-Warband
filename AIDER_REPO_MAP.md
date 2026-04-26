# AIDER_REPO_MAP.md

Mapa automático generado por Aider para el Module System de Mount & Blade: Warband.

---

Here are summaries of some files present in my git repository.
Do not propose changes to these files, treat them as *read-only*.
If you need to edit any of these files, ask me to *add them to the chat* first.

ID_animations.py

ID_factions.py

ID_info_pages.py

ID_items.py

ID_map_icons.py

ID_menus.py

ID_meshes.py

ID_mission_templates.py

ID_music.py

ID_particle_systems.py

ID_parties.py

ID_party_templates.py

ID_postfx_params.py

ID_presentations.py

ID_quests.py

ID_scene_props.py

ID_scenes.py

ID_scripts.py

ID_skills.py

ID_sounds.py

ID_strings.py:
⋮
│str_updating_faction_notes_for_s14_temp_=_reg4 = 1900
⋮
│str_caravan_in_s10_considers_s11_total_price_dif_=_reg3 = 1929
⋮
│str_num_companion_stacks_=_reg10 = 1989
⋮
│str_s4_unassigned_centers_plus_landless_lords_=_reg4 = 2047
⋮
│str_combined_bonuses_and_penalties_=_reg0 = 2256
⋮
│str_result_stalemate_patience_roll_=_reg3 = 2281
⋮
│str_envoymodified_diplomacy_score_honor_plus_relation_plus_envoy_persuasion_=_reg4 = 2394
⋮
│str___s3_price_=_reg4_calradian_average_reg6_capital_reg11_s4_base_reg1modified_by_raw_mater
ial_reg
⋮
│str_giver_troop_=_s2 = 2567
⋮
│str_test_effective_relation_=_reg3 = 2594
│str_g_talk_troop_=_reg0__g_encountered_party_=_reg1__slot_value_=_reg2 = 2595
⋮
│str_intrigue_impatience=_reg3_must_be_less_than_100 = 2636
⋮
│str_preliminary_result_for_political_=_reg4 = 2714
⋮
│str_result_for_political_=_reg41 = 2717
⋮
│str_chance_of_success_=_reg1 = 2736
│str_random_=_reg3 = 2737
⋮
│str_error_lady_selected_=_s9 = 2877
⋮

ID_tableau_materials.py

ID_troops.py

Readme.txt

build_module.bat

header_animations.py:
⋮
│def acf_anim_length(x):
⋮
│def get_byte(f):
⋮
│def pack2f(a,b):
⋮
│def pack4f(a,b,c,d):
⋮

header_common.py:
⋮
│def reg(reg_no):
⋮
│def find_object(objects,object_id):
⋮

header_dialogs.py:
⋮
│def other(other_troop_id):
⋮

header_factions.py:
⋮
│def max_player_rating(rating):
⋮
│def find_faction(factions,faction_id):
⋮

header_game_menus.py:
⋮
│def menu_text_color(color):
⋮

header_ground_types.py

header_item_modifiers.py

header_items.py:
⋮
│def weight(x):
⋮
│def get_weight(y):
⋮
│def head_armor(x):
⋮
│def get_head_armor(y):
⋮
│def body_armor(x):
⋮
│def get_body_armor(y):
⋮
│def leg_armor(x):
⋮
│def get_leg_armor(y):
⋮
│def difficulty(x):
⋮
│def get_difficulty(y):
⋮
│def hit_points(x):
⋮
│def get_hit_points(y):
⋮
│def spd_rtng(x):
⋮
│def get_speed_rating(y):
⋮
│def shoot_speed(x):
⋮
│def get_missile_speed(y):
⋮
│def horse_scale(x):
⋮
│def weapon_length(x):
⋮
│def shield_width(x):
⋮
│def shield_height(x):
⋮
│def get_weapon_length(y):
⋮
│def max_ammo(x):
⋮
│def get_max_ammo(y):
⋮
│def swing_damage(damage,damage_type):
⋮
│def get_swing_damage(y):
⋮
│def thrust_damage(damage,damage_type):
⋮
│def get_thrust_damage(y):
⋮
│def horse_speed(x):
⋮
│def horse_maneuver(x):
⋮
│def horse_charge(x):
⋮
│def food_quality(x):
⋮
│def abundance(x):
⋮
│def get_abundance(y):
⋮
│def accuracy(x):
⋮
│def custom_kill_info(x): # you have to add ico_custom_x (where x is a number between 1 and 
7) mesh 
⋮

header_map_icons.py

header_meshes.py

header_mission_templates.py:
⋮
│def xsize(n):
⋮
│def ysize(n):
⋮

header_mission_types.py

header_music.py

header_operations.py

header_particle_systems.py

header_parties.py:
⋮
│def carries_goods(x):
│  return (((bignum | x) << pf_carry_goods_bits) & pf_carry_goods_mask)
│def carries_gold(x):
⋮

header_postfx.py

header_presentations.py

header_quests.py

header_scene_props.py:
⋮
│def spr_hit_points(x):
⋮
│def get_spr_hit_points(y):
⋮
│def spr_use_time(x):
⋮
│def get_spr_use_time(y):
⋮

header_scenes.py

header_skills.py

header_skins.py

header_sounds.py

header_strings.py:
⋮
│def find_string(strings,string_id):
⋮

header_tableau_materials.py

header_terrain_types.py

header_triggers.py:
⋮
│def ti_val(iv):
⋮

header_troops.py:
⋮
│def entry(n):
⋮
│def level(v):
⋮
│def wp_one_handed(x):
│  return (((bignum | x) & 0x3FF) << one_handed_bits)
│def wp_two_handed(x):
│  return (((bignum | x) & 0x3FF) << two_handed_bits)
│def wp_polearm(x):
│  return (((bignum | x) & 0x3FF) << polearm_bits)
│def wp_archery(x):
│  return (((bignum | x) & 0x3FF) << archery_bits)
│def wp_crossbow(x):
│  return (((bignum | x) & 0x3FF) << crossbow_bits)
│def wp_throwing(x):
│  return (((bignum | x) & 0x3FF) << throwing_bits)
│def wp_firearm(x):
⋮
│def find_troop(troops,troop_id):
⋮
│def upgrade(troops,troop1_id,troop2_id):
⋮
│def upgrade2(troops,troop1_id,troop2_id,troop3_id):
⋮

module_animations.py

module_constants.py

module_dialogs.py

module_factions.py

module_game_menus.py

module_info.py

module_info_pages.py

module_items.py

module_map_icons.py

module_meshes.py

module_mission_templates.py

module_music.py

module_particle_systems.py

module_parties.py

module_party_templates.py

module_postfx.py

module_presentations.py

module_quests.py

module_scene_props.py

module_scenes.py

module_scripts.py

module_simple_triggers.py

module_skills.py

module_skins.py

module_sounds.py

module_strings.py

module_tableau_materials.py

module_triggers.py

module_troops.py:
⋮
│def wp(x):
⋮
│def wpe(m,a,c,t):
⋮
│def wpex(o,w,p,a,c,t):
⋮
│def wp_melee(x):
⋮

module_variables.py

process_animations.py:
⋮
│def compile_action_sets(actions):
⋮
│def write_actions(action_set,num_action_codes,action_codes,file_name):
⋮
│def save_python_header(action_codes):
⋮

process_common.py:
⋮
│def convert_to_identifier(s0):
⋮
│def convert_to_identifier_with_no_lowercase(s0):
⋮
│def replace_spaces(s0):
⋮

process_dialogs.py:
⋮
│def save_dialog_states(dialog_states):
⋮
│def save_triggers(variable_list,variable_uses,triggers,tag_uses,quick_strings):
⋮
│def compile_sentence_tokens(sentences):
⋮
│def create_auto_id(sentence,auto_ids):
⋮
│def create_auto_id2(sentence,auto_ids):
⋮
│def 
save_sentences(variable_list,variable_uses,sentences,tag_uses,quick_strings,input_states,outp
ut
⋮

process_factions.py:
⋮
│def compile_relations():
⋮
│def save_factions(relations):
⋮
│def two_to_pow(x):
⋮
│def save_python_header():
⋮

process_game_menus.py:
⋮
│def save_game_menu_item(ofile,variable_list,variable_uses,menu_item,tag_uses,quick_strings):
⋮
│def save_game_menus(variable_list,variable_uses,tag_uses,quick_strings):
⋮
│def save_python_header():
⋮

process_global_variables.py:
⋮
│def compile_all_global_vars(variable_list,variable_uses, triggers, sentences, game_menus, 
mission_t
⋮

process_global_variables_unused.py

process_info_pages.py:
⋮
│def save_info_pages():
⋮
│def save_python_header():
⋮

process_init.py

process_items.py:
⋮
│def get_item_code(item):
⋮
│def save_python_header():
⋮
│def write_items(variable_list,variable_uses,tag_uses,quick_strings):
⋮

process_line_correction.py

process_map_icons.py:
⋮
│def save_map_icons(variable_list,variable_uses,tag_uses,quick_strings):
⋮
│def save_python_header():
⋮

process_meshes.py:
⋮
│def save_meshes():
⋮
│def save_python_header():
⋮

process_mission_tmps.py:
⋮
│def 
save_triggers(file,template_name,triggers,variable_list,variable_uses,tag_uses,quick_strings)
:
⋮
│def save_mission_template_group(file,entry):
⋮
│def save_mission_templates(variables,variable_uses,tag_uses,quick_strings):
⋮
│def save_python_header():
⋮

process_music.py:
⋮
│def save_python_header():
⋮
│def save_tracks():
⋮

process_operations.py:
⋮
│def get_id_value(tag, identifier, tag_uses):
⋮
│def get_identifier_value(str, tag_uses):
⋮
│def load_quick_strings(export_dir):
⋮
│def save_quick_strings(export_dir, quick_strings):
⋮
│def load_variables(export_dir,variable_uses):
⋮
│def save_variables(export_dir,variables_list,variable_uses):
⋮
│def ensure_tag_use(tag_uses, tag_no, object_no):
⋮
│def add_tag_use(tag_uses, tag_no, object_no):
⋮
│def load_tag_uses(export_dir):
⋮
│def save_tag_uses(export_dir,tag_uses):
⋮
│def add_cookie(cookies_list,cookie_string):
⋮
│def get_cookie(cookies_list,cookie_string):
⋮
│def check_varible_not_defined(variable_string,variables_list):
⋮
│def add_variable(variable_string,variables_list,variable_uses):
⋮
│def get_variable(variable_string,variables_list,variable_uses):
⋮
│def is_lhs_operation(op_code):
⋮
│def is_lhs_operation_for_global_vars(op_code):
⋮
│def is_can_fail_operation(op_code):
⋮
│def search_quick_string_keys(key, quick_strings):
⋮
│def insert_quick_string_with_auto_id(sentence,quick_strings):
⋮
│def process_param(param,global_vars_list,global_var_uses, local_vars_list, local_var_uses, 
tag_uses
⋮
│def 
save_statement(ofile,opcode,no_variables,statement,variable_list,variable_uses,local_vars_lis
t,
⋮
│def compile_global_vars_in_statement(statement,variable_list, variable_uses):
⋮
│def 
save_statement_block(ofile,statement_name,can_fail_statement,statement_block,variable_list, 
var
⋮
│def compile_global_vars(statement_block,variable_list, variable_uses):
⋮
│def save_simple_triggers(ofile,triggers,variable_list, 
variable_uses,tag_uses,quick_strings):
⋮

process_particle_sys.py:
⋮
│def save_psys_keys(ofile, keys1, keys2):
⋮
│def save_particle_systems():
⋮
│def save_python_header():
⋮

process_parties.py:
⋮
│def save_parties(parties):
⋮
│def save_python_header(parties):
⋮

process_party_tmps.py:
⋮
│def save_party_template_troop(file,troop):
⋮
│def save_party_templates():
⋮
│def save_python_header():
⋮

process_postfx.py:
⋮
│def write_python_header(postfx_params_list):
⋮
│def write_postfx_params(postfx_params_list):
⋮

process_presentations.py:
⋮
│def save_presentations(variable_list,variable_uses,tag_uses,quick_strings):
⋮
│def save_python_header():
⋮

process_quests.py:
⋮
│def save_quests():
⋮
│def save_python_header():
⋮

process_scene_props.py:
⋮
│def save_scene_props(variable_list,variable_uses,tag_uses,quick_strings):
⋮
│def save_python_header():
⋮

process_scenes.py:
⋮
│def save_python_header():
⋮
│def write_vec(ofile,vec):
⋮
│def write_passage(ofile,scenes,passage):
⋮
│def save_scenes(variables,variable_uses,tag_uses):
⋮

process_scripts.py:
⋮
│def save_scripts(variable_list,variable_uses,scripts,tag_uses,quick_strings):
⋮
│def save_python_header():
⋮

process_simple_triggers.py:
⋮
│def save_simple_triggers(variable_list,variable_uses,triggers,tag_uses,quick_strings):
⋮

process_skills.py:
⋮
│def save_skills():
⋮
│def save_python_header():
⋮

process_skins.py:
⋮
│def replace_spaces(s0):
⋮
│def write_face_tex(ofile,tex_set):
⋮
│def write_textures(ofile,tex_set):
⋮
│def write_voices(ofile, voices):
⋮
│def export_skins(skins):
⋮

process_sounds.py:
⋮
│def write_python_header(sounds):
⋮
│def write_sounds(sound_samples, sounds):
⋮
│def compile_sounds(sounds):
⋮

process_strings.py:
⋮
│def save_strings(strings):
⋮
│def save_python_header():
⋮

process_tableau_materials.py:
⋮
│def save_tableau_materials(variable_list,variable_uses,tag_uses,quick_strings):
⋮
│def save_python_header():
⋮

process_tags_unused.py

process_troops.py:
⋮
│def save_troops():
⋮
│def two_to_pow(x):
⋮
│def save_python_header():
⋮

variables.txt

