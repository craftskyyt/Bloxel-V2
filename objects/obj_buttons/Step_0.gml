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
	// ---- Begin Game ----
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
}