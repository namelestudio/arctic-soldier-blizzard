extends Control

@onready var animation_player = $AnimationPlayer
@export var main_theme : AudioStream
@export var main_menu : PackedScene

func _process(delta: float) -> void:
	pass

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if main_theme:
		AudioManager.play_music(main_theme)
	
	animation_player.play("splash_sequence")
	animation_player.animation_finished.connect(_on_animation_player_animation_finished)
	
func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if main_menu:
		get_tree().change_scene_to_packed(main_menu)
