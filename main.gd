extends Node

const deck = ["CLASSIC", "FOOD", "FRIENDS", "NATURE", "SPACE", "SPOOKY", "TECH"]
var decks = []
@onready var seedtext = $TextEdit
@onready var classic = $classic
@onready var nature = $nature
@onready var tech = $tech
@onready var spooky = $spooky
@onready var friends = $friends
@onready var food = $food
@onready var space = $space

var greenstylebox = StyleBoxFlat.new()
var blackstylebox = StyleBoxFlat.new()

func _ready() -> void:
	greenstylebox.bg_color = Color.LIME_GREEN
	blackstylebox.bg_color = Color.DIM_GRAY

func set_all_def() -> void:
	classic.add_theme_stylebox_override("normal", blackstylebox)
	nature.add_theme_stylebox_override("normal", blackstylebox)
	tech.add_theme_stylebox_override("normal", blackstylebox)
	spooky.add_theme_stylebox_override("normal", blackstylebox)
	friends.add_theme_stylebox_override("normal", blackstylebox)
	food.add_theme_stylebox_override("normal", blackstylebox)
	space.add_theme_stylebox_override("normal", blackstylebox)
	
	classic.add_theme_stylebox_override("hover", greenstylebox)
	nature.add_theme_stylebox_override("hover", greenstylebox)
	tech.add_theme_stylebox_override("hover", greenstylebox)
	spooky.add_theme_stylebox_override("hover", greenstylebox)
	friends.add_theme_stylebox_override("hover", greenstylebox)
	food.add_theme_stylebox_override("hover", greenstylebox)
	space.add_theme_stylebox_override("hover", greenstylebox)
 
func _on_classic_pressed() -> void:
	decks.clear()
	decks.append("CLASSIC")
	set_all_def()
	classic.add_theme_stylebox_override("normal", greenstylebox)

func _on_nature_pressed() -> void:
	decks.clear()
	decks.append("NATURE")
	set_all_def()
	nature.add_theme_stylebox_override("normal", greenstylebox)

func _on_tech_pressed() -> void:
	decks.clear()
	decks.append("TECH")
	set_all_def()
	tech.add_theme_stylebox_override("normal", greenstylebox)

func _on_spooky_pressed() -> void:
	decks.clear()
	decks.append("SPOOKY")
	set_all_def()
	spooky.add_theme_stylebox_override("normal", greenstylebox)

func _on_friends_pressed() -> void:
	decks.clear()
	decks.append("FRIENDS")
	set_all_def()
	friends.add_theme_stylebox_override("normal", greenstylebox)

func _on_food_pressed() -> void:
	decks.clear()
	decks.append("FOOD")
	set_all_def()
	food.add_theme_stylebox_override("normal", greenstylebox)

func _on_space_pressed() -> void:
	decks.clear()
	decks.append("SPACE")
	set_all_def()
	space.add_theme_stylebox_override("normal", greenstylebox)
	

func _on_pressed() -> void:
	if decks.size() > 0:
		var text = seedtext.text
		if text.is_valid_int():
			text = int(text)
		else:
			text = int(hash(text)) + 69
		for i in range(2):
			var eligible = []
			for ball_set in deck:
				if decks.has(ball_set):
					continue
				eligible.append(ball_set)
			seed(text)
			decks.append(eligible.pick_random())
		seedtext.text = decks[1] + " " + decks[2]
		decks.clear()
		set_all_def()
	else:
		seedtext.text = "select run main deck"
		
