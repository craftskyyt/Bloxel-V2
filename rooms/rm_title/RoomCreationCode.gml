// defaults for a new game
global.start_room = rm_underground
global.start_x = 340
global.start_y = 260
global.start_facing = 2
global.playtime = 0

global.new_game = false
global.title_buttons = false
global.has_save = false

// check if the player has a save file with data in it
if (file_exists("bloxel.ini"))
{
	ini_open("bloxel.ini")

	if (ini_section_exists("Save1"))
	{
		global.start_room   = ini_read_real("Save1", "room", global.start_room)
		global.start_x      = ini_read_real("Save1", "x", global.start_x)
		global.start_y      = ini_read_real("Save1", "y", global.start_y)
		global.start_facing = ini_read_real("Save1", "facing", global.start_facing)
		global.playtime     = ini_read_real("Save1", "time", 0)

		global.has_save = true
	}

	ini_close()
}

// create the right button on the Instances layer (draws above the background)
if (global.has_save)
{
	instance_create_layer(7, 63, "Instances", obj_buttons_continue)   // Continue / Reset / ...
}
else
{
	instance_create_layer(7, 63, "Instances", obj_buttons)            // Begin Game / ...
}