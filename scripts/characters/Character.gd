extends Node2D
class_name Character

enum CharacterType { PLAYER, PARTY, ENEMY }  # 타입 추가

@export var character_name: String = "Character"  #name of character
@export var max_hp: int = 5
@export var attack_damage: int = 1  # 공격력 추가

@export var character_type: CharacterType = CharacterType.ENEMY #inspector 기본값은 ENEMY


var current_hp: int = 5
var is_dead: bool = false  # 사망 여부


func _ready():
	current_hp = max_hp
	update_ui()

func update_ui():
	$NameLabel.text = character_name
	$HPLabel.text = "HP: %d/%d" % [current_hp, max_hp]

func on_turn_start():
	print("%s 턴 시작" % character_name)
	
func take_damage(amount: int):
	current_hp -= amount
	if current_hp <= 0:
		current_hp = 0
		is_dead = true
		print("%s 사망!" % character_name)
	else:
		print("%s가 %d 데미지 받음 (남은 HP: %d)" % [character_name, amount, current_hp])
	update_ui()

func attack(target: Character):
	print("%s가 %s를 공격!" % [character_name, target.character_name])
	target.take_damage(attack_damage)

func is_ally() -> bool: #Identify Ally
	return character_type != CharacterType.ENEMY #CharacterType이 적이 아니면 = Ally

func is_enemy() -> bool: #Identify Enemy
	return character_type == CharacterType.ENEMY #CharacterType이 적이면 = Enemy
	
