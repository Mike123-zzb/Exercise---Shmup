extends CharacterBody2D

var speed = 200

@export var  bullet_element:PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var  move_dir = Input.get_axis("left","right")
	velocity.x = move_dir*speed
	
	if Input.is_action_just_pressed("shoot"):
		var newBullet = bullet_element.instantiate()
		get_tree().current_scene.add_child(newBullet)
		newBullet.global_position = global_position

	
	move_and_slide()
