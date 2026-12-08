extends Control

#node paths
@onready var completion_label: Label = $"Completion label"


func _ready() -> void:
	#connection with the child_exited signal
	child_exiting_tree.connect(_on_child_exited_tree)
	#hides the completion_label
	completion_label.hide()

func _process(delta: float) -> void:
	pass

func _on_child_exited_tree(node: Node) -> void:
	#call deferred is for a delay in an execution to prevent crashes
	_check_remaining_buttons.call_deferred()

func _check_remaining_buttons() -> void:
	#sets the number to zero
	var button_count = 0
	#raises the tile (button) count by 1 for each child of that node type
	for child in get_children():
		if child is Button:
			button_count += 1
	#if the button count is zero, this function happens
	if button_count == 0:
		_all_buttons_gone()

func _all_buttons_gone() -> void:
	#shows the completion label
	completion_label.show()
	#creates a tween for making the label bigger
	var tween = create_tween()
	tween.tween_property(completion_label, "scale", Vector2(1.0, 1.0), 2.0)
	#wait until the tween is finished
	await tween.finished
	#wait another 2 seconds after that
	await get_tree().create_timer(2.0).timeout
	#changes the scene back to the title screen
	get_tree().change_scene_to_file("res://scenes/title screen/title screen.tscn")
