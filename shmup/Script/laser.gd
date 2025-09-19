extends RigidBody2D
const GPU_PARTICLES_2D = preload("uid://cr85oba6wbutc")
@export var shoot_speed = 150
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	apply_impulse(Vector2(0,-shoot_speed))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node) -> void:
	print("hit")
	var new_explosion = GPU_PARTICLES_2D.instantiate()
	new_explosion
	get_tree().current_scene.add_child(new_explosion)
	new_explosion.global_position = global_position
	new_explosion.one_shot = true
	body.queue_free()
	self.queue_free()
	get_tree().current_scene.increment_score()
