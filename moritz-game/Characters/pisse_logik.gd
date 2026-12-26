extends Node
@onready var body: CharacterBody3D = get_parent()
@onready var cam: Camera3D = $"../Camera3D"
@onready var pBarPisse: ProgressBar = $"../CanvasLayer/PisseContainer/ProgressBar"
const PEE_TEMPLATE = preload("res://Characters/Pee.tscn")

@export var fillSpeed: float = 1.0 # per second
@export var peeSpeed: float = 5.0
@export var peePerProgress: int = 2

var peeProgress = 0.0
var currentFill = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if currentFill > 0 and Input.is_action_pressed("Pissen"):
		currentFill = clamp(currentFill - delta * peeSpeed, 0, 100)
		peeProgress += delta * 15
		
		if peeProgress > 1 and currentFill > 0:
			peeProgress = 0
			
			for i in range(peePerProgress):
				var instance = PEE_TEMPLATE.instantiate()
				get_tree().current_scene.add_child(instance)
				instance.global_position = body.global_position - body.global_transform.basis.z.normalized() * 1
				var forward_dir = -cam.global_transform.basis.z.normalized() * 1
				instance.apply_central_impulse(forward_dir * 1.0)
	else:
		currentFill += delta * fillSpeed
		
	pBarPisse.value = currentFill
