extends Node3D

# This script displays the Hydrogen atom as seen by quantum mechanics (in s orbital)

var t = 0

func _ready() -> void:
	randomize()


func _process(delta: float) -> void:
	var rotation = Vector3(1 - (randf() * 2), 1 - (randf() * 2), 1 - (randf() * 2))
	look_at(rotation)
