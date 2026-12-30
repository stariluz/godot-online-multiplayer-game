extends Control

#region Definitions
const PORT: int = 3000

var main_scene: PackedScene = preload("uid://cs6gjyxqv3881")

@onready var host_button:Button=$HBoxContainer/HostButton
@onready var join_button:Button=$HBoxContainer/JoinButton
#endregion Definitions

#region Buil-in Methods
func _ready() -> void:
	host_button.pressed.connect(_on_host_pressed)
	join_button.pressed.connect(_on_play_pressed)
	multiplayer.connected_to_server.connect(_on_connected_to_server)
#endregion Built-in Methods

#region Signals
func _on_host_pressed()->void:
	var server_peer: ENetMultiplayerPeer = ENetMultiplayerPeer.new()
	server_peer.create_server(PORT)
	multiplayer.multiplayer_peer = server_peer
	get_tree().change_scene_to_packed(main_scene)


func _on_play_pressed()->void:
	var client_peer: ENetMultiplayerPeer = ENetMultiplayerPeer.new()
	client_peer.create_client("127.0.0.1", PORT)
	multiplayer.multiplayer_peer = client_peer


func _on_connected_to_server() -> void:
	get_tree().change_scene_to_packed(main_scene)
	
#endregion Signals
