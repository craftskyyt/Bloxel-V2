// ---- slide in ----
if (sliding)
{
	if (slide_delay > 0)
	{
		slide_delay--;
		exit;
	}

	x += (target_x - x) * 0.15;

	if (abs(target_x - x) < 0.5)
	{
		x = target_x;
		sliding = false;
	}
	exit;
}

// ---- input ----
if (keyboard_check_pressed(ord("Z")) && !started)
{
	// ---- Continue ----
	if (image_index == 0)
	{
		started = true;
		audio_play_sound(snd_select, 1, false);

		// the player is positioned by obj_player's Room Start event
		global.load_x = global.start_x;
		global.load_y = global.start_y;
		global.load_facing = global.start_facing;
		global.load_pending = true;

		global.new_game = false;

		// fade to black, then go to the game
		if (!instance_exists(obj_transition)) instance_create_layer(0, 0, "Instances", obj_transition);

		with (obj_transition)
		{
			target_room = global.start_room;
			spawn_player = true;
			state = 1;
		}
	}

	// ---- Reset: delete the save and go back to the New Game title ----
	else if (image_index == 1)
	{
		started = true;
		audio_play_sound(snd_select, 1, false);

		if (file_exists("bloxel.ini")) file_delete("bloxel.ini");

		global.start_room = rm_underground;
		global.start_x = 340;
		global.start_y = 260;
		global.start_facing = 2;
		global.playtime = 0;
		global.has_save = false;

		// rm_title's Creation Code runs again, finds no save and creates obj_buttons
		room_restart();
	}
}