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

// ---- navigation ----
if (key_up_pressed() && !started)
{
	if (image_index != 0) image_index += -1;
	else image_index = 3;

	audio_play_sound(snd_guimove, 1, false);
}

if (key_down_pressed() && !started)
{
	if (image_index != 3) image_index += 1;
	else image_index = 0;

	audio_play_sound(snd_guimove, 1, false);
}

// ---- input ----
if (key_select_pressed() && !started)
{
	// ---- Begin Game ----
	if (image_index == 0)
	{
		started = true;
		audio_play_sound(snd_select, 1, false);

		global.load_x = global.start_x;
		global.load_y = global.start_y;
		global.load_facing = global.start_facing;
		global.load_pending = true;

		global.new_game = false;

		if (!instance_exists(obj_transition)) instance_create_layer(0, 0, "Instances", obj_transition);

		with (obj_transition)
		{
			target_room = global.start_room;
			spawn_player = true;
			state = 1;
		}
	}
}