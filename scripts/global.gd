extends Node

var coins_timer: Timer 
var faster_timer: Timer 
var more_blood_timer: Timer 
var new_dragon_timer: Timer 

const SAVE_PATH: String = "user://save_game.tres"
var data: SuperSaver # YA BOY

func _ready() -> void:
	coins_timer = create_timer(_on_coins_timeout)
	faster_timer = create_timer(_on_faster_timeout)
	more_blood_timer = create_timer(_on_more_blood_timeout)
	new_dragon_timer = create_timer(_on_new_dragon_timeout)
	load_data()

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("save"):
		save_data()
	elif Input.is_action_just_pressed("reset"):
		reset()

func save_data() -> void:
	ResourceSaver.save(data, SAVE_PATH)

func load_data() -> void:
	if ResourceLoader.exists(SAVE_PATH):
		data = ResourceLoader.load(SAVE_PATH)
	else:
		data = SuperSaver.new()

func reset() -> void:
	data = SuperSaver.new()
	save_data()
	

func create_timer(callback: Callable) -> Timer:
	var timer := Timer.new()
	timer.one_shot = true
	timer.timeout.connect(callback) # that cool that it's can be actually used like this
	add_child(timer)
	return timer

func _on_coins_timeout() -> void:
	data.coins += 10
	data.blood_time *= 1.2
	save_data()

func _on_new_dragon_timeout() -> void:
	data.dragons += 1
	if data.new_dragon_cost <= 150:
		data.new_dragon_cost = roundi(data.new_dragon_cost * randf_range(1.0, 1.1))
	data.new_dragon_time *= 1.2
	save_data()

func _on_faster_timeout() -> void:
	data.pressed_time -= 0.4
	data.faster_cost = roundi(data.faster_cost * randf_range(1.3, 1.5))
	data.faster_time *= 1.2
	save_data()

func _on_more_blood_timeout() -> void:
	data.blood_for_one += 1
	data.more_blood_cost = roundi(data.more_blood_cost * randf_range(1.3, 1.5))
	data.more_blood_time *= 1.2
	save_data()
