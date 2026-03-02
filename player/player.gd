@tool
class_name Player
extends Node2D

@export_group("Jump")

@export_range(-1000.0, -100.0, 0.5) var jump_speed := -200.0:
	set(val):
		jump_speed = val
		_on_jump_params_changed()

@export_range(100.0, 1000.0, 0.5) var jump_gravity := 100.0:
	set(val):
		jump_gravity = val
		_on_jump_params_changed()

@export_range(50.0, 500.0, 0.5)  var max_speed := 200.0:
	set(val):
		max_speed = val
		_on_jump_params_changed()


func _on_jump_params_changed() -> void:
	if Engine.is_editor_hint():
		queue_redraw()


## This will draw a basic jump arc, assuming a fixed initial velocity and gravity
func _draw() -> void:
	var start_pos: Vector2 = global_position

	# Assume max horizontal velocity for the visualization
	var initial_velocity := Vector2(max_speed, jump_speed)
	var gravity := Vector2.DOWN * jump_gravity
	var max_steps := 50
	var dt := 0.1

	for i in range(max_steps):
		var t := i * dt

		# From equations of motion:
		#   s = s0 + ut + 0.5at^2
		var pos := start_pos + initial_velocity * t + 0.5 * gravity * (t * t)
		if pos.y > global_position.y:
			# Hit the ground!
			break

		draw_circle(pos, 5.0, Color.GREEN, true)
