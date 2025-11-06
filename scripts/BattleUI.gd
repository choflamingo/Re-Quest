extends CanvasLayer

signal attack_pressed  # 시그널 선언

func _ready():
	$AttackButton.pressed.connect(_on_attack_button_pressed)
	$RestartButton.pressed.connect(_on_restart_button_pressed)

	hide_ui()

func show_ui():
	$AttackButton.visible = true

func hide_ui():
	$AttackButton.visible = false

func show_result(message: String):
	$ResultLabel.text = message
	$ResultLabel.visible = true
	$RestartButton.visible = true

func _on_attack_button_pressed():
	attack_pressed.emit()

func _on_restart_button_pressed():
	BattleManager.reset_battle()
