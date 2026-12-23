extends Area2D # Makes this script control a 2D detection area.

func _ready() -> void: # Runs once when the node enters the scene.
	body_entered.connect(_on_body_entered) # Connects the body_entered signal to our custom function.

func _on_body_entered(body: Node2D) -> void: # Runs whenever a physics body enters this Area2D.
	if body.is_in_group("player"): # Checks whether the body belongs to the "player" group.
		get_tree().reload_current_scene.call_deferred() # Restarts the current scene safely after the current physics operation.
