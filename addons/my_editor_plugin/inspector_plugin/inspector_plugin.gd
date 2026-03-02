class_name MyInspectorPlugin
extends EditorInspectorPlugin


func _can_handle(object: Object) -> bool:
	return object is EnemyResource


func _parse_property(object: Object, type: Variant.Type, name: String,
		hint_type: PropertyHint, hint_string: String, usage_flags: int,
		wide: bool) -> bool:

	if name == "level":
		var property := EnemyLevelEditorProperty.new()
		add_property_editor(name, property)
		return true

	return false
