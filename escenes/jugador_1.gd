extends Node2D

var moure = false
var of = Vector2(0,0)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if moure:
		position.y = get_global_mouse_position().y -of
	


func _on_button_button_down() -> void:
	moure = true
	of = get_global_mouse_position().y - global_position.y


func _on_button_button_up() -> void:
	moure = false
