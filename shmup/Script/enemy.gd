extends CharacterBody2D


@export var move_dir = Vector2(0,0)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	velocity = move_dir


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	move_and_slide()
