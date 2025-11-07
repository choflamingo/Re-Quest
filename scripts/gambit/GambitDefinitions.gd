extends Node

# 조건 목록 (ID: 표시 이름)
const CONDITIONS = {
	"enemy_exists": "적이 존재하면",
	"ally_low_hp": "아군 HP < 50%",
	"self_low_hp": "자신 HP < 30%"
}

# 행동 목록 (ID: 표시 이름)
const ACTIONS = {
	"attack": "일반 공격",
	"strong_attack": "강공격 (x2)",
	"defend": "방어",
	"do_nothing": "대기"
}

# 조건 체크 함수
static func check_condition(condition_id: String, character: Character, all_characters: Array) -> bool:
	match condition_id:
		"enemy_exists":
			return check_enemy_exists(character, all_characters)
		"ally_low_hp":
			return check_ally_low_hp(character, all_characters)
		"self_low_hp":
			return check_self_low_hp(character)
		_:
			print("⚠️ 알 수 없는 조건: %s" % condition_id)
			return false

# 행동 실행 함수
static func execute_action(action_id: String, character: Character, all_characters: Array) -> bool:
	match action_id:
		"attack":
			return action_attack(character, all_characters, 1)
		"strong_attack":
			return action_attack(character, all_characters, 2)
		"defend":
			print("🛡️ %s: 방어" % character.character_name)
			return true
		"do_nothing":
			print("💤 %s: 대기" % character.character_name)
			return true
		_:
			print("⚠️ 알 수 없는 행동: %s" % action_id)
			return false

# === 조건 체크 구현 ===
static func check_enemy_exists(character: Character, all_characters: Array) -> bool:
	for c in all_characters:
		if character.is_ally() != c.is_ally() and not c.is_dead:
			return true
	return false

static func check_ally_low_hp(character: Character, all_characters: Array) -> bool:
	for c in all_characters:
		if c.is_ally() and not c.is_dead:
			var hp_percent = float(c.current_hp) / float(c.max_hp)
			if hp_percent < 0.5:
				return true
	return false

static func check_self_low_hp(character: Character) -> bool:
	var hp_percent = float(character.current_hp) / float(character.max_hp)
	return hp_percent < 0.3

# === 행동 실행 구현 ===
static func action_attack(character: Character, all_characters: Array, multiplier: int) -> bool:
	var target = find_enemy_target(character, all_characters)
	if target:
		var damage = character.attack_damage * multiplier
		print("⚔️ %s: 공격 (x%d) → %s에게 %d 데미지" % [character.character_name, multiplier, target.character_name, damage])
		target.take_damage(damage)
		return true
	return false

static func find_enemy_target(character: Character, all_characters: Array) -> Character:
	for c in all_characters:
		if character.is_ally() != c.is_ally() and not c.is_dead:
			return c
	return null
