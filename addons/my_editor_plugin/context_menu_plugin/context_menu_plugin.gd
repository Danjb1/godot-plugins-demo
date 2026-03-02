class_name MyContextMenuPlugin
extends EditorContextMenuPlugin


func _popup_menu(paths: PackedStringArray) -> void:
	if paths.size() != 1:
		# We require exactly 1 item to be selected
		return

	var file := paths[0]
	if not file.ends_with(".png"):
		# We only support .PNG images
		return

	add_context_menu_item("Process Image", _on_process_image_requested)


func _on_process_image_requested(paths: PackedStringArray) -> void:
	var file := paths[0]
	var image = Image.load_from_file(file)

	# Pretend we edited the image in some way...
	print("Image size = ", image.get_size())

	# After modifying Resources we need to restart the editor
	_request_restart()


func _request_restart() -> void:
	var dialog := AcceptDialog.new()
	dialog.title = "Restart Editor"
	dialog.dialog_text = "Godot needs to restart to refresh modified files.\n" + \
		"Press OK to restart now, or Cancel to restart manually later.\n" + \
		"All changes will be saved!"
	dialog.add_cancel_button("Cancel")
	dialog.confirmed.connect(_on_restart_accepted)
	EditorInterface.popup_dialog_centered(dialog)


func _on_restart_accepted() -> void:
	EditorInterface.restart_editor()
