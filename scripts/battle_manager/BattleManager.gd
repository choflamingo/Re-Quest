extends Node

var current_turn: int = 0  # 0=용사, 1=적
var characters: Array = []  # 전투 참여 캐릭터들
var battle_ui: CanvasLayer = null  # UI 참조
var battle_ended: bool = false #전투 종료 플래그


func _ready():
	print("BattleManager 준비됨")

func start_turn():  
	if battle_ended: # 애초에 끝났는지 사전 차단
		return
	
	check_battle_end()    # 승패 체크
	if battle_ended:
		return
		
	var current_character = characters[current_turn]
	current_character.on_turn_start()
	
	if current_character.character_type == Character.CharacterType.PLAYER:
		# 용사 턴: UI 보이기
		if battle_ui:
			battle_ui.show_ui()
	else:
		# 적 턴: 자동 공격
		auto_attack()

func next_turn():
	if battle_ui:
		battle_ui.hide_ui()
		
	check_battle_end()    # 승패 체크
	if battle_ended:
		return
	
	current_turn += 1
	if current_turn >= characters.size():
		current_turn = 0
	
	start_turn()
	
func auto_attack():
	var attacker = characters[current_turn]
	var target = find_target_to_attack(attacker)
	
	if target:
		attacker.attack(target)
		await get_tree().create_timer(1.0).timeout  # 1초 대기
		next_turn()
		
func player_attack():
	var attacker = characters[current_turn]
	var target = find_target_to_attack(attacker)
	
	if target:
		attacker.attack(target)
		await get_tree().create_timer(0.5).timeout
		next_turn()
		
func find_target_to_attack(attacker: Character) -> Character: #타겟 찾기
	for character in characters:
		if attacker.is_ally() != character.is_ally() and not character.is_dead:
			return character
	return null
		
func check_battle_end():
	var ally_alive = false # 지금은 파티원 죽으면 지는걸로. 나중에 바꿔도댐
	var enemy_alive = false
	
	for character in characters:
		if not character.is_dead:
			if character.is_ally():
				ally_alive = true
			#elif 팀원 얘기 여기에
			else:
				enemy_alive = true
	
	if not ally_alive:
		end_battle(false) #defeat
	#elif 팀원
	elif not enemy_alive:
		end_battle(true) #loss
		
func end_battle(victory: bool):
	battle_ended = true
	
	if battle_ui:
		battle_ui.hide_ui()
		if victory: 
			battle_ui.show_result("Victory!")
		else:
			battle_ui.show_result("Defeat")

func reset_battle():
	battle_ended = true
	current_turn = 0
	get_tree().reload_current_scene()
