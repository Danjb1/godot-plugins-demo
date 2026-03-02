@tool
class_name EnemyLevelEditorGUI
extends Control

signal level_changed(value: int)
signal auto_calc_pressed

@onready var _level_spin_box: SpinBox = %LevelSpinBox
@onready var _auto_calc_button: Button = %AutoCalcButton


func _ready():
	_level_spin_box.value_changed.connect(_on_level_changed)
	_auto_calc_button.pressed.connect(_on_auto_calc_pressed)


func refresh(enemy: EnemyResource) -> void:
	if _level_spin_box:
		_level_spin_box.value = enemy.level


func get_focusable_elements() -> Array[Control]:
	return [_level_spin_box, _auto_calc_button]


func _on_level_changed(value: float) -> void:
	level_changed.emit(int(value))


func _on_auto_calc_pressed() -> void:
	auto_calc_pressed.emit()
