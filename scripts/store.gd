extends Node2D

const LABELS: Array = ["Hello my goooooood goood friend. I won't see you 'gain so buy what you want", "Yooo Hooo Buy And Sell, all you need", "Don't be shy...", "Keep it simple", "Salom, yaxshimisiz?", "Asalom Aleykum", "Skidka yoq, brother", "Don't ask where i get the dragons", "No refunds", "Buy dragon for x3 and get seconds as gift", "Ohh no u can lose if you don't buy dragon", "You really want wait so much?", "I have no time stranger", "Plz faster", "CoolNickname", "Thanks for buying!"]

@onready var coins_label: Label = $Panel/Coins/Label
@onready var faster_label: Label = $Panel/Faster/Label
@onready var more_blood_label: Label = $Panel/MoreBlood/Label
@onready var new_dragon_label: Label = $Panel/NewDragon/Label

@onready var coins_label2: Label = $Panel/Coins/Label2
@onready var faster_label2: Label = $Panel/Faster/Label2
@onready var more_blood_label2: Label = $Panel/MoreBlood/Label2
@onready var new_dragon_label2: Label = $Panel/NewDragon/Label2

@onready var text: Label = $Label

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	text.set_text(LABELS.pick_random())

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not global.coins_timer.is_stopped():
		coins_label2.set_text("%.1f s" % global.coins_timer.time_left)
	else:
		coins_label2.set_text("")
	if not  global.new_dragon_timer.is_stopped():
		new_dragon_label2.set_text("%.1f s" % global.new_dragon_timer.time_left)
	else:
		new_dragon_label2.set_text("")
	if not global.faster_timer.is_stopped():
		faster_label2.set_text("%.1f s" % global.faster_timer.time_left)
	else:
		faster_label2.set_text("")
	if not global.more_blood_timer.is_stopped():
		more_blood_label2.set_text("%.1f s" % global.more_blood_timer.time_left)
	else:
		more_blood_label2.set_text("")
	faster_label.set_text(str(global.data.faster_cost))
	more_blood_label.set_text(str(global.data.more_blood_cost))
	new_dragon_label.set_text(str(global.data.new_dragon_cost))
		

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/game.tscn")


func _on_new_dragon_pressed() -> void:
	if global.data.coins >= global.data.new_dragon_cost and global.new_dragon_timer.is_stopped():
		global.data.coins -= global.data.new_dragon_cost
		global.new_dragon_timer.start(global.data.new_dragon_time)
	global.save_data()

func _on_more_blood_pressed() -> void:
	if global.data.coins >= global.data.more_blood_cost and global.more_blood_timer.is_stopped():
		global.data.coins -= global.data.more_blood_cost
		global.more_blood_timer.start(global.data.more_blood_time)
	global.save_data()

func _on_faster_pressed() -> void:
	if global.data.coins >= global.data.faster_cost and not global.data.pressed_time <= 1.5 and global.faster_timer.is_stopped():
		global.data.coins -= global.data.faster_cost
		global.faster_timer.start(global.data.faster_time)
	global.save_data()

func _on_coins_pressed() -> void:
	if global.data.blood_1 >= 1 and global.coins_timer.is_stopped():
		global.data.blood_1 -= 1
		global.coins_timer.start(global.data.blood_time)
	global.save_data()
