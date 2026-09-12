extends Area2D

@onready var rich_text_label: RichTextLabel = $RichTextLabel

var active := true


func _on_body_entered(body: Node2D) -> void:
	if body is LetterProp:
		active = false
		return

	if not active:
		return
		
	if body is not Player:
		return
	
	if !body.holding:
		rich_text_label.visible = true
		body.velocity.x = -100
		return
	
	rich_text_label.visible = false
