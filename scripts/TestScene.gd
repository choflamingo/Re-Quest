#extends Node2D
#
#func _ready():
	## UI 추가
	#var ui = preload("res://scenes/BattleUI.tscn").instantiate()
	#add_child(ui)
	#BattleManager.battle_ui = ui
	#
	## UI 시그널 연결
	#ui.attack_pressed.connect(_on_attack_pressed)
	#
	## 캐릭터 등록
	#BattleManager.characters = [$Hero, $Enemy, $Party1]
	#BattleManager.start_turn()
#
#func _on_attack_pressed():
	#BattleManager.player_attack()

extends Node2D

func _ready():
	# === 갬빗 정의 테스트 ===
	print("\n=== 사용 가능한 조건 ===")
	for id in GambitDefinitions.CONDITIONS:
		print("- %s: %s" % [id, GambitDefinitions.CONDITIONS[id]])
	
	print("\n=== 사용 가능한 행동 ===")
	for id in GambitDefinitions.ACTIONS:
		print("- %s: %s" % [id, GambitDefinitions.ACTIONS[id]])
	
	# === 갬빗 데이터 테스트 ===
	var test_gambit = GambitData.new("enemy_exists", "strong_attack", 1)
	print("\n생성된 갬빗: %s" % test_gambit.to_string())
	
	# 갬빗 UI 추가
	var gambit_ui = preload("res://scenes/gambit/GambitUI.tscn").instantiate()
	add_child(gambit_ui)
	gambit_ui.battle_start_requested.connect(_on_battle_start)
	
	# 전투 UI는 숨김 (나중에 전투 시작하면 보임)
	var battle_ui = preload("res://scenes/BattleUI.tscn").instantiate()
	add_child(battle_ui)
	battle_ui.hide()
	
	BattleManager.battle_ui = battle_ui
	BattleManager.characters = [$Hero, $Enemy, $Party1]

func _on_attack_pressed():
	BattleManager.player_attack()

func _on_battle_start():
	print("TestScene: 전투 시작 요청 받음!")
	# 나중에 갬빗 적용하고 전투 시작할 예정
