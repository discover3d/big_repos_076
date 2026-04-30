extends Control

var NewGameFilename : String = "scene/new_game.tscn"
var LoadProgress : Array = [1]
var ActiveGameInstance : Node

const ConfigFilename : String = "user://config.ini"
var AppConfig : ConfigFile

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

###################################################################################################
#	Main Panel
func _on_button_begin_new_pressed():
	$PanelMain.hide()
	LoadNewGame()

func _on_button_configure_pressed():
	$PanelMain.hide()
	$PanelConfigure.show()

func _on_button_exit_pressed():
	get_tree().root.propagate_notification( NOTIFICATION_WM_CLOSE_REQUEST )
	get_tree().quit()

###################################################################################################
#	Volume Panel
func _on_h_slider_vol_main_value_changed( value ):
	AudioServer.set_bus_volume_db( MainVolumeBus, value )

func _on_h_slider_vol_ambient_value_changed( value ):
	AudioServer.set_bus_volume_db( AmbientVolumeBus, value )

func _on_h_slider_vol_effects_value_changed( value ):
	AudioServer.set_bus_volume_db( EffectsVolumeBus, value )

func _on_h_slider_vol_music_value_changed( value ):
	AudioServer.set_bus_volume_db( MusicVolumeBus, value )

func _on_h_slider_vol_voice_value_changed( value ):
	AudioServer.set_bus_volume_db( VoiceVolumeBus, value )

func _on_h_slider_vol_weather_value_changed( value ):
	AudioServer.set_bus_volume_db( WeatherVolumeBus, value )

func _on_button_close_config_pressed():
	SaveConfig()
	$PanelConfigure.hide()
	$PanelMain.show()

###################################################################################################
#	Configuration
func InitConfig() -> void :
	AmbientVolumeBus = AudioServer.get_bus_index( "Ambient" )
	EffectsVolumeBus = AudioServer.get_bus_index( "Effects" )
	MainVolumeBus = AudioServer.get_bus_index( "Master" )
	MusicVolumeBus = AudioServer.get_bus_index( "Music" )
	VoiceVolumeBus = AudioServer.get_bus_index( "Voice" )
	WeatherVolumeBus = AudioServer.get_bus_index( "Weather" )
	AmbientVolumeSlider = $PanelConfigure/VBoxContainer/HBoxVolAmbient/HSliderVolAmbient
	EffectsVolumeSlider = $PanelConfigure/VBoxContainer/HBoxVolEffects/HSliderVolEffects
	MainVolumeSlider = $PanelConfigure/VBoxContainer/HBoxVolMain/HSliderVolMain
	MusicVolumeSlider = $PanelConfigure/VBoxContainer/HBoxVolMusic/HSliderVolMusic
	VoiceVolumeSlider = $PanelConfigure/VBoxContainer/HBoxVolVoice/HSliderVolVoice
	WeatherVolumeSlider = $PanelConfigure/VBoxContainer/HBoxVolWeather/HSliderVolWeather

func WriteDefaults() -> void:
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
	$PanelConfigure/VBoxContainer/HBoxVolAmbient/HSliderVolAmbient.set_value_no_signal( AppConfig.get_value( "Audio", "Ambient", 0.0 ) )
	$PanelConfigure/VBoxContainer/HBoxVolEffects/HSliderVolEffects.set_value_no_signal( AppConfig.get_value( "Audio", "Effects", 0.0 ) )
	$PanelConfigure/VBoxContainer/HBoxVolMain/HSliderVolMain.set_value_no_signal( AppConfig.get_value( "Audio", "Main", 0.0 ) )
	$PanelConfigure/VBoxContainer/HBoxVolMusic/HSliderVolMusic.set_value_no_signal( AppConfig.get_value( "Audio", "Music", 0.0 ) )
	$PanelConfigure/VBoxContainer/HBoxVolVoice/HSliderVolVoice.set_value_no_signal( AppConfig.get_value( "Audio", "Voice", 0.0 ) )
	$PanelConfigure/VBoxContainer/HBoxVolWeather/HSliderVolWeather.set_value_no_signal( AppConfig.get_value( "Audio", "Weather", 0.0 ) )

func SaveConfig()->void:
	AppConfig.set_value( "Audio", "Ambient", AudioServer.get_bus_volume_db( AmbientVolumeBus ) )
	AppConfig.set_value( "Audio", "Effects", AudioServer.get_bus_volume_db( EffectsVolumeBus ) )
	AppConfig.set_value( "Audio", "Main", AudioServer.get_bus_volume_db( MainVolumeBus ) )
	AppConfig.set_value( "Audio", "Music", AudioServer.get_bus_volume_db( MusicVolumeBus ) )
	AppConfig.set_value( "Audio", "Voice", AudioServer.get_bus_volume_db( VoiceVolumeBus ) )
	AppConfig.set_value( "Audio", "Weather", AudioServer.get_bus_volume_db( WeatherVolumeBus ) )
	AppConfig.save(ConfigFilename)

###################################################################################################
#	Load NewGame
func LoadNewGame()->void:
	ResourceLoader.load_threaded_request( NewGameFilename )
	var newGame = ResourceLoader.load_threaded_get( NewGameFilename )
	ActiveGameInstance = newGame.instantiate()
	add_child( ActiveGameInstance )
	ActiveGameInstance.reparent( self )

###################################################################################################
#	Called when the node enters the scene tree for the first time.
func _ready():
	InitConfig()
	ReadConfig()
