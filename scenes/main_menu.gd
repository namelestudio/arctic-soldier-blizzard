extends Control

func _process(delta: float) -> void:
	pass

func _ready() -> void:
	fade_in_effect()
	
func fade_in_effect():
	modulate.a = 0.0
	# (Object, Property, Value, Duration)
	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 1.0, 3.0)
