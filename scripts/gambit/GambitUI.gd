# scripts/gambit/GambitUI.gd
extends CanvasLayer

# 선택된 갬빗 정보
var selected_condition: String = ""
var selected_action: String = ""

# 시그널 (나중에 전투 시작 알림용)
signal battle_start_requested

func _ready():
	# 버튼 시그널 연결
	$Panel/VBoxContainer/HBoxContainer/ConditionButton.pressed.connect(_on_condition_button_pressed)
	$Panel/VBoxContainer/HBoxContainer/ActionButton.pressed.connect(_on_action_button_pressed)
	$Panel/VBoxContainer/StartBattleButton.pressed.connect(_on_start_battle_pressed)
	
	print("GambitUI 준비 완료")

# 조건 버튼 클릭
func _on_condition_button_pressed():
	print("조건 버튼 클릭됨")
	# 나중에 선택 팝업 띄울 예정
	selected_condition = "적이 존재하면"
	update_ui()

# 행동 버튼 클릭
func _on_action_button_pressed():
	print("행동 버튼 클릭됨")
	# 나중에 선택 팝업 띄울 예정
	selected_action = "강공격"
	update_ui()

# 전투 시작 버튼 클릭
func _on_start_battle_pressed():
	if selected_condition == "" or selected_action == "":
		print("⚠️ 조건과 행동을 모두 선택하세요!")
		return
	
	print("✅ 갬빗 설정 완료: IF %s THEN %s" % [selected_condition, selected_action])
	battle_start_requested.emit()

# UI 업데이트
func update_ui():
	var condition_btn = $Panel/VBoxContainer/HBoxContainer/ConditionButton
	var action_btn = $Panel/VBoxContainer/HBoxContainer/ActionButton
	
	if selected_condition != "":
		condition_btn.text = selected_condition
	else:
		condition_btn.text = "조건 선택"
	
	if selected_action != "":
		action_btn.text = selected_action
	else:
		action_btn.text = "행동 선택"
