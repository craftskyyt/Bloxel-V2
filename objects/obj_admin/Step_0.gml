// ---- closed: press P to open the passcode screen ----
if (admin_state == 0)
{
	if (keyboard_check_pressed(ord("P")) && !global.paused)
	{
		admin_state = 1;
		input_string = "";
		wrong_flash = 0;
		keyboard_string = "";
		global.paused = true;
		global.save_open = true;
	}
	exit;
}

// ---- entering passcode ----
if (admin_state == 1)
{
	input_string = keyboard_string;

	if (keyboard_check_pressed(vk_enter))
	{
		if (input_string == correct_code)
		{
			admin_state = 2;
			sel = 0;
			audio_play_sound(snd_select, 1, false);
		}
		else
		{
			wrong_flash = 40;
			input_string = "";
			keyboard_string = "";
		}
	}

	if (keyboard_check_pressed(vk_escape))
	{
		admin_state = 0;
		global.paused = false;
		global.save_open = false;
	}

	if (wrong_flash > 0) wrong_flash--;
	exit;
}

// ---- admin panel ----
if (admin_state == 2)
{
	if (keyboard_check_pressed(vk_escape))
	{
		admin_state = 0;
		global.paused = false;
		global.save_open = false;
		exit;
	}

	var _n = array_length(options);
	if (keyboard_check_pressed(vk_up))
	{
		sel = (sel - 1 + _n) mod _n;
		audio_play_sound(snd_guimove, 1, false);
	}
	if (keyboard_check_pressed(vk_down))
	{
		sel = (sel + 1) mod _n;
		audio_play_sound(snd_guimove, 1, false);
	}

	if (keyboard_check_pressed(vk_enter))
	{
		audio_play_sound(snd_select, 1, false);

		if (sel == 0) // Unlock All Keys
		{
			if (!variable_global_exists("collected_keys")) global.collected_keys = [];

			with (obj_key)
			{
				if (!array_contains(global.collected_keys, key_id))
				{
					array_push(global.collected_keys, key_id);
				}
				instance_destroy();
			}

			with (obj_grabkey)
			{
				if (!array_contains(global.collected_keys, target_key_id))
				{
					array_push(global.collected_keys, target_key_id);
				}
				instance_destroy();
			}
		}
		else if (sel == 1) // Reset Playtime
		{
			global.playtime = 0;
		}
		else if (sel == 2) // Warp To Room
		{
			admin_state = 3;
			warp_input = "";
			warp_error = "";
			keyboard_string = "";
		}
		else if (sel == 3) // Toggle Noclip
		{
			global.noclip = !global.noclip;
		}
		else if (sel == 4) // Close
		{
			admin_state = 0;
			global.paused = false;
			global.save_open = false;
		}
	}
	exit;
}

// ---- warp input ----
if (admin_state == 3)
{
	warp_input = keyboard_string;

	if (keyboard_check_pressed(vk_enter))
	{
		var _target = asset_get_index(warp_input);

		if (_target != -1 && room_exists(_target))
		{
			admin_state = 0;
			global.paused = false;
			global.save_open = false;
			room_goto(_target);
		}
		else
		{
			warp_error = "Room not found.";
			warp_input = "";
			keyboard_string = "";
		}
	}

	if (keyboard_check_pressed(vk_escape))
	{
		admin_state = 2; // back to the panel, not fully closed
		keyboard_string = "";
	}
}