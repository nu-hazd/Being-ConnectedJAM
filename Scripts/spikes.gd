extends Area2D
class_name Spikes
signal playerInSpikes

func _on_body_entered(body: Node2D) -> void:
	if body is PlayerBall:
		playerInSpikes.emit()
