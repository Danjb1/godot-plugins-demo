class_name EnemyResource
extends Resource

@export var level := 1
@export var health := 10
@export var accuracy := 10
@export var strength := 10
@export var defence := 10


func _init(
		p_level := 1,
		p_health := 10,
		p_accuracy := 10,
		p_strength := 10,
		p_defence := 10) -> void:
	level = p_level
	health = p_health
	accuracy = p_accuracy
	strength = p_strength
	defence = p_defence
