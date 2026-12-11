extends PanelContainer
class_name GainMenu

@onready var grid_container: GridContainer = $VBoxContainer/GridContainer

func _ready() -> void:
	EventBus.button_pressed.connect(_on_button_pressed)

func add_card(card: CardHand, ammount: int = 1) -> void:
	grid_container.add_child(card)

func connect_gain_menu() -> void:
	for card in grid_container.get_children():
		var card_hand := card as CardHand
		if card_hand and not card_hand.reparent_requested.is_connected(_on_item_scene_reparent_requested):
			card_hand.reparent_requested.connect(_on_item_scene_reparent_requested)

func _on_item_scene_reparent_requested(card: Control) -> void:
	card.reparent(grid_container)

func _on_button_pressed(button: String) -> void:
	match button:
		"Take all": 
			for card in grid_container.get_children():
				print(card.card_data.title)
			queue_free()
