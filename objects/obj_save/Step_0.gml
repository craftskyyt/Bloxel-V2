var _confirm = key_select_pressed();
var _cancel  = key_cancel_pressed();

// ---- GUI closed: press select while touching the save point to open it ----
if (!gui_open)
{
	if (place_meeting(x, y, obj_player) && key_select_pressed() && !global.paused)
	{
		gui_open = true;
		state = 0;
		sel = 0;
		global.paused = true;
		global.save_open = true;
		audio_play_sound(snd_power, 1, false);
	}
	exit;
}

// ---- GUI open ----
if (state == 0)
{
	if (key_left_pressed() || key_right_pressed())
	{
		sel = (sel + 1) mod 2;
		audio_play_sound(snd_guimove, 1, false);
	}

	if (_cancel)
	{
		audio_play_sound(snd_select, 1, false);
		gui_open = false;
		global.paused = false;
		global.save_open = false;
	}
	else if (_confirm)
	{
		if (sel == 0) // Save
{
    ini_open("bloxel.ini");
    ini_write_real("Save1", "room", room);
    ini_write_real("Save1", "x", obj_player.x);
    ini_write_real("Save1", "y", obj_player.y);
    ini_write_real("Save1", "facing", obj_player.facing_direction);
    ini_write_real("Save1", "time", global.playtime);

    // save collected keys as a plain delimited string (no quotes/JSON)
    if (!variable_global_exists("collected_keys")) global.collected_keys = [];
    ini_write_string("Save1", "keys", keys_to_string(global.collected_keys));

    ini_close();

    audio_play_sound(snd_save, 1, false);
    state = 1;
}
		else // Return
		{
			audio_play_sound(snd_select, 1, false);
			gui_open = false;
			global.paused = false;
			global.save_open = false;
		}
	}
}
else if (state == 1) // "File saved." showing
{
	if (_confirm || _cancel)
	{
		gui_open = false;
		global.paused = false;
		global.save_open = false;
	}
}