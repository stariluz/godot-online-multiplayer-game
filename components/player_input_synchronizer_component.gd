class_name PlayerInputSynchronizerComponent
extends MultiplayerSynchronizer

#region Definitions
@export var movement: Vector2 = Vector2.ZERO
#endregion Definitions

#region Built-in Methods
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _process(_delta: float) -> void:
	if is_multiplayer_authority():
		gather_input()
#endregion Built-in Methods

#region Private Methods
func gather_input():
	movement = Input.get_vector(
		"move_left", "move_right", "move_up", "move_down"
	)
#endregion Private  Methods
