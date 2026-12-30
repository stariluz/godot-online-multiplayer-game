extends CharacterBody2D

#region Definitions
const VELOCITY_FACTOR: float = 100
#endregion Definitions

#region Built-in Methods
func _process(delta: float) -> void:
	var movement: Vector2 = Input.get_vector(
		"move_left",
		"move_right",
		"move_up",
		"move_down")
	
	velocity = movement * VELOCITY_FACTOR
	move_and_slide()
#endregion Built-in Methods
