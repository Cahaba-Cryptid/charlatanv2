## Global game state autoload. Holds the current RunData and manages
## run lifecycle. This is the ONLY global access point for run state.
##
## Usage: GameState.run.deck, GameState.run.enfeld, etc.
## Never cache RunData — always go through GameState.run.
class_name GameState extends Node

signal run_started
signal run_ended

## The active run. Null between runs (main menu, etc.)
var run: RunData


## Start a fresh run with the given base cards and starter divination set.
func start_run(base_cards: Array[CardData], starter_set: DivinationSetData) -> void:
	run = RunData.new()
	run.deck.initialize(base_cards)
	run.owned_sets.append(starter_set)
	run.active_set = starter_set
	run_started.emit()


## End the current run. Call this on win, doom-death, or quit.
func end_run() -> void:
	run = null
	run_ended.emit()


## -- Persistence --

func save_run(path: String) -> Error:
	if not run:
		return ERR_INVALID_DATA
	return ResourceSaver.save(run, path)


func load_run(path: String) -> Error:
	if not ResourceLoader.exists(path):
		return ERR_FILE_NOT_FOUND
	var loaded: Resource = ResourceLoader.load(path)
	if loaded is RunData:
		run = loaded as RunData
		run_started.emit()
		return OK
	return ERR_INVALID_DATA
