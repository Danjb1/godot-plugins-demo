@tool
extends EditorScript


## Deletes all ReferenceRect nodes in the current scene
func _run() -> void:
	var scene_root := EditorInterface.get_edited_scene_root()
	for child in scene_root.find_children('*'):
		if child is ReferenceRect:
			child.queue_free()
			EditorInterface.mark_scene_as_unsaved()
