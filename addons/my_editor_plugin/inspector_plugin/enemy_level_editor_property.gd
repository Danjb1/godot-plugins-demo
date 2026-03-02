class_name EnemyLevelEditorProperty
extends EditorProperty

const GUI_SCENE := preload("uid://dqijomal0a6y5")

var _gui: EnemyLevelEditorGUI

var enemy: EnemyResource
var is_being_updated := false


func _init() -> void:
	_init_gui()
	_on_gui_ready.call_deferred()


func _init_gui() -> void:
	_gui = GUI_SCENE.instantiate()
	_gui.level_changed.connect(_on_level_changed)
	_gui.auto_calc_pressed.connect(_on_auto_calc_pressed)
	add_child(_gui)


func _on_gui_ready() -> void:
	for elem in _gui.get_focusable_elements():
		if elem:
			add_focusable(elem)
		else:
			push_warning("GUI returned invalid focusable element")


func _update_property() -> void:
	var new_enemy := get_edited_object()

	is_being_updated = true
	enemy = new_enemy
	_refresh_ui()
	is_being_updated = false


func _on_level_changed(new_level: int) -> void:
	_set_level_internal(new_level)


func _on_auto_calc_pressed() -> void:
	if is_being_updated:
		# Don't make changes while an update is in progress
		return

	var new_level = _auto_calc_level()
	_set_level_internal(new_level)
	_refresh_ui()


func _auto_calc_level() -> int:
	var sum := enemy.health + enemy.strength + enemy.accuracy + enemy.defence
	return (int)(sum / 4.0)


func _set_level_internal(new_level: int) -> void:
	enemy.level = new_level
	emit_changed(get_edited_property(), enemy.level)


func _refresh_ui() -> void:
	_gui.refresh(enemy)
