extends Node

class_name SysInfo

var _sysInfo : Dictionary = {
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_sysInfo[ "ScreenWidth" ] = get_viewport().get_window().size.x
	print_debug( "ScreenWidth: ", _sysInfo.get( "ScreenWidth" ) )
	_sysInfo[ "ScreenHeight" ] = get_viewport().get_window().size.y
	print_debug( "ScreenHeight: ", _sysInfo.get( "ScreenHeight" ) )
