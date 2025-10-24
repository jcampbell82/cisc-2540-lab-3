extends Area2D
@onready var sfx_coin: AudioStreamPlayer = $sfx_coin
func _on_body_entered(body):
	if body.name == "player":
		var main = get_tree().root.get_node("MainWorld")  # find main scene
		main.add_score(1)  # add 1 point
		queue_free()
		sfx_coin.play
