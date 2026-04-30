extends Control

class_name LootCard

@export var _TitleLabel : Label
@export var _IconTexture : TextureRect
@export var _DescriptionLabel : Label

var Loot : GameLoot

func SetItem( loot:GameLoot) -> void:
	Loot = loot
	_TitleLabel.text = loot.Name
	if loot.Icon != null:
		_IconTexture.Texture = loot.Icon
	_DescriptionLabel.text = loot.Description
	queue_redraw()

func _on_button_close_card_pressed():
	self.hide()

func _ready():
	set_position( DisplayServer.screen_get_size() )
	print_debug("LootCard: {LC}".format( { "LC":Loot } ) )
