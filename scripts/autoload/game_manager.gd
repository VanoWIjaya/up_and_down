extends Node

enum GAMESTATE {
	MAIN_MENU,
	PLAYING,
	PAUSE,
	LEVEL_COMPLETED,
	GAME_COMPLETED
}

signal game_state_chaged(new_state: int)

const TOTAL_LEVEL: int = 5

var current_state: int = GAMESTATE.MAIN_MENU
var current_level: int = 1

func change_game_state(next_state: int) -> void:
	if current_state == next_state:
		return

	current_state = next_state
	game_state_chaged.emit(current_state)

func set_current_level(level_number: int) -> void:
	if level_number < 1 or level_number > TOTAL_LEVEL:
		push_warning("Invalid level number: %d" % level_number)
		return

	current_level = level_number