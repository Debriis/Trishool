extends Node2D

@onready var spawn: Marker2D = $spawn
@onready var isha: CharacterBody2D = $"../Isha"
@onready var shiva: CharacterBody2D = $"../Shiva"


func _ready():
	isha.connect("died", Callable(self, "_on_isha_died"))
	shiva.connect("died", Callable(self, "_on_shiva_died"))


func _on_isha_died():
	isha.respawn(spawn.global_position)


func _on_shiva_died():
	shiva.respawn(spawn.global_position)
