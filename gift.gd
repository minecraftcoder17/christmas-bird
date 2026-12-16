extends Node2D


func _on_area_2d_body_entered(body: Node2D) -> void:
	hide()
	$Area2D.set_deferred("monitoring", false)
	body.get_parent()._on_scored()
	await get_tree().create_timer(5.0).timeout
	show()
	$Area2D.set_deferred("monitoring", true)
