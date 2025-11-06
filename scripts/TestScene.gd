extends Node2D

func _ready():
	# UI 추가
	var ui = preload("res://scenes/BattleUI.tscn").instantiate()
	add_child(ui)
	BattleManager.battle_ui = ui
	
	# UI 시그널 연결
	ui.attack_pressed.connect(_on_attack_pressed)
	
	# 캐릭터 등록
	BattleManager.characters = [$Hero, $Enemy, $Party1]
	BattleManager.start_turn()

func _on_attack_pressed():
	BattleManager.player_attack()
