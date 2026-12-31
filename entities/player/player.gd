class_name Player
extends CharacterBody2D

#region Definitions
const VELOCITY_FACTOR: float = 100

@onready var player_input_synchronizer_component: PlayerInputSynchronizerComponent = $PlayerInputSynchronizerComponent

var input_multiplayer_authority: int
#endregion Definitions

#region Built-in Methods
func _ready() -> void:
	player_input_synchronizer_component.set_multiplayer_authority(input_multiplayer_authority)
	set_process(is_multiplayer_authority())


func _process(_delta: float) -> void:
	velocity = player_input_synchronizer_component.movement * VELOCITY_FACTOR
	move_and_slide()
#endregion Built-in Methods
