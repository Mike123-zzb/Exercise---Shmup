extends Timer

@export var enemy_scene = preload("res://shmup/elements/enemy.tscn")

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	pass


func _on_timeout() -> void:
	var  new_enemy:Node2D = enemy_scene.instantiate()
	get_tree().current_scene.add_child(new_enemy)
	new_enemy.position.y = -100
	new_enemy.position.x = randf_range(0,1200)
