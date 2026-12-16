if (!instance_exists(obj_controller)) instance_create_depth(0, 0, 0, obj_controller);
if (!instance_exists(obj_dialogue)) instance_create_depth(0, 0, 0, obj_dialogue);
if (!instance_exists(obj_settings)) instance_create_depth(0, 0, 0, obj_settings);
if (!instance_exists(obj_admin)) instance_create_depth(0, 0, 0, obj_admin);


// variables (defaults for a new game)
global.start_room = rm_underground
global.start_x = 340
global.start_y = 260
global.start_facing = 2
global.playtime = 0

global.new_game = false
global.title_buttons = false
global.has_save = false

if (!variable_global_exists("collected_keys")) global.collected_keys = []

// control defaults (WASD is primary, Arrow Keys always work too)
global.upbutton     = ord("W")
global.downbutton   = ord("S")
global.leftbutton   = ord("A")
global.rightbutton  = ord("D")
global.selectbutton = ord("Z")
global.cancelbutton = ord("X")
global.sprintbutton = vk_shift
global.cmenubutton = ord("C")

// if a save exists, read it
if (file_exists("bloxel.ini"))
{
	ini_open("bloxel.ini")

	if (ini_section_exists("Save1"))
	{
		global.start_x      = ini_read_real("Save1", "x", global.start_x)
		global.start_y      = ini_read_real("Save1", "y", global.start_y)
		global.start_facing = ini_read_real("Save1", "facing", global.start_facing)
		global.playtime     = ini_read_real("Save1", "time", 0)

		var _keys_str = ini_read_string("Save1", "keys", "")
		global.collected_keys = string_to_keys(_keys_str)

		// read room by NAME and convert back to an index safely
		var _room_name = ini_read_string("Save1", "room", room_get_name(global.start_room))
		var _room_index = asset_get_index(_room_name)

		if (_room_index == -1 || !room_exists(_room_index))
		{
			global.start_room = rm_underground // fallback if the saved room no longer exists
		}
		else
		{
			global.start_room = _room_index
		}

		global.has_save = true
	}

	ini_close()
}

// create the right button AFTER the save has been read
if (global.has_save)
{
	instance_create_depth(7, 63, 100, obj_buttons_continue)
}
else
{
	instance_create_depth(7, 63, 100, obj_buttons)
}