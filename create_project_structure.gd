# res://create_project_structure.gd
@tool
extends EditorScript

func _run() -> void:
	var base_dirs := [
		"scenes/ui",
		"scenes/pet",
		"scenes/minigames",
		"scripts",
		"assets/models",
		"assets/anims",
		"assets/textures",
		"assets/sfx",
		"assets/music",
	]

	for d in base_dirs:
		DirAccess.make_dir_recursive_absolute("res://%s" % d)

	# --- Escenas ---
	_write_scene("res://scenes/ui/Home.tscn", "Home")
	_write_scene("res://scenes/ui/HUD.tscn", "HUD")
	_write_scene("res://scenes/ui/Bars.tscn", "Bars")

	_write_scene("res://scenes/pet/Pet.tscn", "Pet")

	_write_scene("res://scenes/minigames/Rhythm.tscn", "Rhythm")
	_write_scene("res://scenes/minigames/Runner.tscn", "Runner")

	# --- Scripts ---
	_write_script("res://scripts/PetState.gd", """
extends Node
class_name PetState
# stats, decay, estados
""")

	_write_script("res://scripts/SaveSystem.gd", """
extends Node
class_name SaveSystem
# load / save, migraciones
""")

	_write_script("res://scripts/Economy.gd", """
extends Node
class_name Economy
# monedas, precios
""")

	_write_script("res://scripts/GameRouter.gd", """
extends Node
class_name GameRouter
# cambio de pantallas
""")

	_write_script("res://scripts/RhythmGame.gd", """
extends Node
class_name RhythmGame
""")

	_write_script("res://scripts/RunnerGame.gd", """
extends Node
class_name RunnerGame
""")

	print("Estructura creada ✅")

func _write_scene(path:String, root_name:String) -> void:
	var content := "[gd_scene format=3]\n[node name=\"%s\" type=\"Node\"]\n" % root_name
	var f := FileAccess.open(path, FileAccess.WRITE)
	f.store_string(content)
	f.close()

func _write_script(path:String, body:String) -> void:
	var f := FileAccess.open(path, FileAccess.WRITE)
	f.store_string(body.strip_edges(true, true) + "\n")
	f.close()
