extends Node2D

@onready var label: Label = $Label
var score = 0
func _ready() -> void:
	label.text = "0"


func increment_score():
	score += 1
	label.text = str(score)
	$SFXExplosion.play()
