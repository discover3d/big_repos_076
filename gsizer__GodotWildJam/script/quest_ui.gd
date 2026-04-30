extends CenterContainer

var LootCardUI : PackedScene = load("res://scene/loot_card.tscn")
var SelectedLootCard := LootCardUI.instantiate()
var SelectedRewardIndex : int = -1
var SelectedQuestIndex : int = -1
var QuestData : Quest

func GetQuestJournalData() -> void:
#	get quest from PlayerData
	if PlayerData.SelectedQuest != -1:
		QuestData = PlayerData.QuestJournal[ PlayerData.SelectedQuest ]
	else:
		QuestData = Quest.new()
		QuestData.Generate()
		PlayerData.SelectedQuest = 0
		PlayerData.QuestJournal.append( QuestData )
	$PanelQuestJournal/VBoxContainer/QuestJournalList.clear()
	$PanelQuestJournal/VBoxContainer/QuestJournalList.add_item( QuestData.Title )

func UpdateSelectedQuest() -> void:
	$PanelSelectedQuest/VBoxContainer/LabelTitle.text = QuestData.ShortText
	$PanelSelectedQuest/VBoxContainer/LabelDescription.text = QuestData.StoryText
	$PanelSelectedQuest/VBoxContainer/RewardList.clear()
	for item in QuestData.RewardOptions:
		$PanelSelectedQuest/VBoxContainer/RewardList.add_item( item.Name )

####################################################################################################
#	Quest Journal Panel
func _on_quest_journal_list_item_selected(index):
	SelectedQuestIndex = index
	QuestData = PlayerData.QuestJournal[ SelectedQuestIndex ]
	if $PanelSelectedQuest.is_visible_in_tree():
		UpdateSelectedQuest()

func _on_quest_journal_list_item_activated(index):
	SelectedQuestIndex = index
	QuestData = PlayerData.QuestJournal[ SelectedQuestIndex ]
	UpdateSelectedQuest()
	$PanelQuestJournal.hide()
	$PanelSelectedQuest.show()

####################################################################################################
#	Quest Information Panel
func _on_reward_list_item_selected(index):
#	select the indicated item
	SelectedRewardIndex = index
	SelectedLootCard.SetItem( QuestData.RewardOptions[ SelectedRewardIndex ] )
	SelectedLootCard.show()

func _on_button_accept_quest_pressed():
	QuestData.Status = QuestData.States.Accepted
	$PanelSelectedQuest.hide()

func _on_button_delay_quest_pressed():
	QuestData.Status = QuestData.States.Delayed
	$PanelSelectedQuest.hide()

func _unhandled_key_input(event):
	if event.is_action_released( "toggle_quest_journal" ):
		$PanelQuestJournal.visible = !$PanelQuestJournal.is_visible_in_tree()

####################################################################################################
#	Scene
# Called when the node enters the scene tree for the first time.
func _ready():
	add_child( SelectedLootCard )
	SelectedLootCard.reparent( self )
	SelectedLootCard.visible = false
	GetQuestJournalData()
	UpdateSelectedQuest()
