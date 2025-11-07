extends Resource
class_name GambitData

# 갬빗 구성 요소
var condition_id: String = ""  # 조건 ID (예: "enemy_exists")
var action_id: String = ""     # 행동 ID (예: "strong_attack")
var priority: int = 0          # 우선순위 (낮을수록 먼저)

func _init(cond: String = "", act: String = "", prio: int = 0):
	condition_id = cond
	action_id = act
	priority = prio

func is_valid() -> bool:
	return condition_id != "" and action_id != ""

func as_string() -> String:
	return "Gambit[%d]: IF %s THEN %s" % [priority, condition_id, action_id]
