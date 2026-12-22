extends Area2D

@export var victory_screen: VictoryScreen


func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		victory_screen.show_screen.call_deferred()
