@tool
extends EditorPlugin

var _dock: EditorDock
var _inspector_plugin: MyInspectorPlugin
var _context_menu_plugin: MyContextMenuPlugin


func _enter_tree() -> void:
	_add_custom_dock()
	_inspector_plugin = MyInspectorPlugin.new()
	add_inspector_plugin(_inspector_plugin)
	_context_menu_plugin = MyContextMenuPlugin.new()
	add_context_menu_plugin(
		EditorContextMenuPlugin.CONTEXT_SLOT_FILESYSTEM, _context_menu_plugin)


func _exit_tree() -> void:
	_remove_custom_dock()
	remove_inspector_plugin(_inspector_plugin)
	remove_context_menu_plugin(_context_menu_plugin)


func _add_custom_dock() -> void:
	# Instantiate our dock scene
	var dock_scene = preload("uid://et1vlpcev2mw").instantiate()

	# Create an EditorDock to house our scene
	_dock = EditorDock.new()
	_dock.add_child(dock_scene)
	_dock.title = "My Dock"
	_dock.default_slot = EditorDock.DOCK_SLOT_LEFT_UL
	_dock.available_layouts = EditorDock.DOCK_LAYOUT_VERTICAL | EditorDock.DOCK_LAYOUT_FLOATING

	add_dock(_dock)


func _remove_custom_dock():
	remove_dock(_dock)
	_dock.queue_free()
