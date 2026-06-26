extends Node2D

var direccio: Vector2
var rng = RandomNumberGenerator.new()
var velocitat = 400
var puntuacio = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	direccio.x = rng.randf()-0.5
	direccio.y = rng.randf()-0.5
	direccio = direccio.normalized()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var dalt = get_parent().get_node("dalt")
	var baix = get_parent().get_node("baix")
	var esquerra = get_parent().get_node("esquerra")
	var dreta = get_parent().get_node("dreta")
	position+=delta*velocitat*direccio
	if position.y + $areapilota/collisiopilota.shape.radius >= baix.position.y: _rebotary()
	if position.y - $areapilota/collisiopilota.shape.radius <= dalt.position.y: _rebotary()
	if position.x - $areapilota/collisiopilota.shape.radius <= esquerra.position.x: _gol()
	if position.x + $areapilota/collisiopilota.shape.radius >= dreta.position.x: _gol()
	
func _rebotary() -> void:
	direccio.y *= -1

func _rebotarx() -> void:
	direccio.x *= -1

func _gol() -> void:
	get_tree().reload_current_scene()

func _on_areajugador_2_area_entered(area: Area2D) -> void:
	if area.get_parent().name=="pilota": 
		_rebotarx()
		velocitat+=50


func _on_areajugador_1_area_entered(area: Area2D) -> void:
	if area.get_parent().name=="pilota": 
		_rebotarx()
		velocitat+=50
