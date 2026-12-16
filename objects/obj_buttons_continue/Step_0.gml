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
	else image_index = 4;

	audio_play_sound(snd_guimove, 1, false);
}

if (key_down_pressed() && !started)
{
	if (image_index != 4) image_index += 1;
	else image_index = 0;

	audio_play_sound(snd_guimove, 1, false);
}

// ---- input ----
if (key_select_pressed() && !started)
{
	// ---- Continue ----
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
	else if (image_index == 1) // Reset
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
		global.collected_keys = [];   // clear collected keys on reset

		room_restart();
	}
}