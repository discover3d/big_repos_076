extends Control

var AmbientVolumeBus : int
var EffectsVolumeBus : int
var MainVolumeBus : int
var MusicVolumeBus : int
var VoiceVolumeBus : int
var WeatherVolumeBus : int

var AmbientVolumeSlider : HSlider
var EffectsVolumeSlider : HSlider
var MainVolumeSlider : HSlider
var MusicVolumeSlider : HSlider
var VoiceVolumeSlider : HSlider
var WeatherVolumeSlider : HSlider

const ConfigFilename : String = "user://config.ini"
var AppConfig : ConfigFile

const SaveDir : String = "user://saves/"
const SaveExtension : String = ".tscn"
var SaveScene : PackedScene
var SaveFileDict : Dictionary = {}
var SaveFileSelected : int = -1

@onready var MainScene : PackedScene = load( "res://Scenes/main_level.tscn" )
@onready var SaveFileItemList : ItemList = $PanelSaves/VBoxContainer/SaveGameItemList

enum { MENU=0, CONFIG=1, SAVES=2, PAUSE=3 , RUN=4 }
var CurrentState := MENU
var PreviousState := MENU

###############################################################################
#	Configuration
func WriteDefaults()->void:
	AppConfig.clear()
	AppConfig.set_value( "Audio", "Ambient", 0.0 )
	AppConfig.set_value( "Audio", "Effects", 0.0 )
	AppConfig.set_value( "Audio", "Main", 0.0 )
	AppConfig.set_value( "Audio", "Music", 0.0 )
	AppConfig.set_value( "Audio", "Voice", 0.0 )
	AppConfig.set_value( "Audio", "Weather", 0.0 )
	AppConfig.save( ConfigFilename )

func ReadConfig()->void:
	AppConfig = ConfigFile.new()
	var configErr = AppConfig.load( ConfigFilename )
	if configErr != OK : WriteDefaults()
	AudioServer.set_bus_volume_db( AmbientVolumeBus, AppConfig.get_value( "Audio", "Ambient", 0.0 ) )
	AudioServer.set_bus_volume_db( EffectsVolumeBus, AppConfig.get_value( "Audio", "Effects", 0.0 ) )
	AudioServer.set_bus_volume_db( MainVolumeBus, AppConfig.get_value( "Audio", "Main", 0.0 ) )
	AudioServer.set_bus_volume_db( MusicVolumeBus, AppConfig.get_value( "Audio", "Music", 0.0 ) )
	AudioServer.set_bus_volume_db( VoiceVolumeBus, AppConfig.get_value( "Audio", "Voice", 0.0 ) )
	AudioServer.set_bus_volume_db( WeatherVolumeBus, AppConfig.get_value( "Audio", "Weather", 0.0 ) )

func SaveConfig()->void:
	AppConfig.set_value( "Audio", "Ambient", AudioServer.get_bus_volume_db( AmbientVolumeBus ) )
	AppConfig.set_value( "Audio", "Effects", AudioServer.get_bus_volume_db( EffectsVolumeBus ) )
	AppConfig.set_value( "Audio", "Main", AudioServer.get_bus_volume_db( MainVolumeBus ) )
	AppConfig.set_value( "Audio", "Music", AudioServer.get_bus_volume_db( MusicVolumeBus ) )
	AppConfig.set_value( "Audio", "Voice", AudioServer.get_bus_volume_db( VoiceVolumeBus ) )
	AppConfig.set_value( "Audio", "Weather", AudioServer.get_bus_volume_db( WeatherVolumeBus ) )
	AppConfig.save(ConfigFilename)

###############################################################################
#	Save Files
func SaveProgress() -> void:
	SaveScene = PackedScene.new()
	var err = SaveScene.pack( get_tree().get_first_node_in_group( "Level" ) )
	if err == OK:
		err =  ResourceSaver.save( SaveScene, SaveDir )
		if err != OK: print_debug( "Error Saving Progress: ", err)

func ListSaveFiles() -> void:
	var dir = DirAccess.open( SaveDir )
	if dir:
		var saveIndex : int = 0
		dir.list_dir_begin()
		var fileName = dir.get_next()
		while fileName != "":
			if dir.current_is_dir():
				break
			if fileName.ends_with( SaveExtension ):
				print_debug( fileName )
				var f = fileName.trim_prefix( SaveDir )
				f = f.trim_suffix( SaveExtension )
				SaveFileItemList.add_item( f )
				SaveFileDict[ saveIndex ] = fileName
				saveIndex += 1
				print_debug( f )
			fileName = dir.get_next()
	else:
		print_debug("Directory Access Error", DirAccess.get_open_error() )

###############################################################################
#	initialize audio server
func InitOptions()->void:
	AmbientVolumeBus = AudioServer.get_bus_index( "Ambient" )
	EffectsVolumeBus = AudioServer.get_bus_index( "Effects" )
	MainVolumeBus = AudioServer.get_bus_index( "Master" )
	MusicVolumeBus = AudioServer.get_bus_index( "Music" )
	VoiceVolumeBus = AudioServer.get_bus_index( "Voice" )
	WeatherVolumeBus = AudioServer.get_bus_index( "Weather" )
	AmbientVolumeSlider = $PanelConfig/VBoxContainer/hbox_volume_ambient/hslider_volume_ambient
	EffectsVolumeSlider = $PanelConfig/VBoxContainer/hbox_volume_effects/hslider_volume_effects
	MainVolumeSlider = $PanelConfig/VBoxContainer/hbox_volume_main/hslider_volume_main
	MusicVolumeSlider = $PanelConfig/VBoxContainer/hbox_volume_music/hslider_volume_music
	VoiceVolumeSlider = $PanelConfig/VBoxContainer/hbox_volume_voice/hslider_volume_voice
	WeatherVolumeSlider = $PanelConfig/VBoxContainer/hbox_volume_weather/hslider_volume_weather

###############################################################################
#	begin
func _ready() -> void:
	InitOptions()
	ReadConfig()
	ListSaveFiles()
	CurrentState = MENU

###############################################################################
# toggle visibility of panels on escape-key
func _unhandled_key_input( event: InputEvent ) -> void:
	if event.is_action_released( "ui_cancel" ):
		match CurrentState:
			MENU:
				if PreviousState == PAUSE:
					PreviousState = CurrentState
					$PanelMain.hide()
					$PanelPause.show()
					CurrentState = RUN
				else:
					PreviousState = CurrentState
				CurrentState = MENU
			CONFIG:
				PreviousState = CurrentState
				$PanelConfig.hide()
				$PanelMain.show()
				CurrentState = MENU
			SAVES:
				PreviousState = CurrentState
				$PanelSaves.hide()
				$PanelMain.show()
				CurrentState = MENU
			RUN:
				PreviousState = CurrentState
				$PanelPause.show()
				CurrentState = PAUSE
			PAUSE:
				PreviousState = CurrentState
				$PanelPause.hide()
				CurrentState = RUN

###############################################################################
#	Main panel
func _on_button_new_pressed() -> void:
	PreviousState = CurrentState
	var inst : Node2D = MainScene.instantiate()
	add_child( inst )
	inst.set_owner( self )
	$PanelMain.hide()
	CurrentState = RUN

func _on_button_continue_pressed() -> void:
	PreviousState = CurrentState
	$PanelMain.hide()
	$PanelSaves.show()
	CurrentState = SAVES

func _on_button_options_pressed() -> void:
	PreviousState = CurrentState
	$PanelMain.hide()
	$PanelConfig.show()
	CurrentState = CONFIG

func _on_button_exit_pressed() -> void:
	get_tree().root.propagate_notification( NOTIFICATION_WM_CLOSE_REQUEST )
	get_tree().quit()

###############################################################################
#	config panel
func _on_panel_config_visibility_changed() -> void:
	if $PanelConfig.is_visible_in_tree():
		PreviousState = CurrentState
		AmbientVolumeSlider.set_value_no_signal( AudioServer.get_bus_volume_db( AmbientVolumeBus ) )
		EffectsVolumeSlider.set_value_no_signal( AudioServer.get_bus_volume_db( EffectsVolumeBus ) )
		MainVolumeSlider.set_value_no_signal( AudioServer.get_bus_volume_db( MainVolumeBus ) )
		MusicVolumeSlider.set_value_no_signal( AudioServer.get_bus_volume_db( MusicVolumeBus ) )
		VoiceVolumeSlider.set_value_no_signal( AudioServer.get_bus_volume_db( VoiceVolumeBus ) )
		WeatherVolumeSlider.set_value_no_signal( AudioServer.get_bus_volume_db( WeatherVolumeBus ) )
		CurrentState = CONFIG

func _on_hslider_volume_ambient_value_changed( value: float ) -> void:
	AudioServer.set_bus_volume_db( AmbientVolumeBus, value )

func _on_hslider_volume_effects_value_changed( value: float ) -> void:
	AudioServer.set_bus_volume_db( EffectsVolumeBus, value )

func _on_hslider_volume_main_value_changed( value: float ) -> void:
	AudioServer.set_bus_volume_db( MainVolumeBus, value )

func _on_hslider_volume_music_value_changed( value: float ) -> void:
	AudioServer.set_bus_volume_db( MusicVolumeBus, value )

func _on_hslider_volume_voice_value_changed( value: float ) -> void:
	AudioServer.set_bus_volume_db( VoiceVolumeBus, value )

func _on_hslider_volume_weather_value_changed( value: float ) -> void:
	AudioServer.set_bus_volume_db( WeatherVolumeBus, value )

func _on_button_close_config_pressed() -> void:
	PreviousState = CurrentState
	SaveConfig()
	$PanelConfig.hide()
	$PanelMain.show()
	CurrentState = MENU

###############################################################################
#	save file panel
func _on_save_game_item_list_item_selected( index ):
	SaveFileSelected = index

func _on_button_load_selected_pressed():
	PreviousState = CurrentState
	# clicked load without selecting a savefile
	if SaveFileSelected != -1:
		# prepend the directory to filename from dictionary
		var saveFileString : String = SaveDir + SaveFileDict[SaveFileSelected]
		print_debug( "Selected Save File: ", saveFileString )
		MainScene = load( saveFileString )
	var inst = MainScene.instantiate()
	add_child( inst )
	inst.set_owner( self )
	CurrentState = RUN
	$PanelSaves.hide()

###############################################################################
#	pause panel
func _on_button_save_now_pressed():
	PreviousState = CurrentState
	SaveProgress()
	$PanelPause.hide()
	CurrentState = RUN

func _on_button_save_exit_pressed():
	PreviousState = CurrentState
	SaveProgress()
	_on_button_exit_pressed()

func _on_button_main_menu_pressed():
	PreviousState = CurrentState
	$PanelPause.hide()
	$PanelMain.show()
	CurrentState = MENU
