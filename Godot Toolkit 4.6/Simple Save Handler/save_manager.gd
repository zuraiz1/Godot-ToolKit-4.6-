# SaveManager.gd
extends Node

const SAVE_PATH = "user://Save_data.dat"
var data_index : Dictionary = {}

func _ready() -> void:
	load_all_data()

func load_all_data():
	if FileAccess.file_exists(SAVE_PATH):
		var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
		var loaded_data = file.get_var()
		if loaded_data is Dictionary:
			data_index = loaded_data
		file.close()

func save_value(entry_name: String, value):
	# Appends or updates the persistent dictionary
	data_index[entry_name] = value
	
	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if file:
		file.store_var(data_index)
		file.close()

func get_value(entry_name: String, default = null):
	return data_index.get(entry_name, default)

func delete_value(entry_name: String):
	# 1. Check if the attribute exists
	if data_index.has(entry_name):
		# 2. Remove it from the dictionary
		data_index.erase(entry_name)
		
		# 3. Save the new dictionary (without the deleted item) to the file
		var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
		if file:
			file.store_var(data_index)
			file.close()
			print("Attribute '", entry_name, "' deleted and file updated.")
	else:
		print("Attribute '", entry_name, "' not found.")

func clear_all_data():
	# Complete reset: wipes the dictionary and the file
	data_index = {}
	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if file:
		file.store_var(data_index)
		file.close()
	print("All save data cleared.")
