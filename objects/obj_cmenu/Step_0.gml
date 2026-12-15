var _up      = key_up_pressed();
var _down    = key_down_pressed();
var _confirm = key_select_pressed();
var _cancel  = key_cancel_pressed();

// ---- closed: press C to open (not while another menu is open) ----
if (!menu_open)
{
	if (key_cmenu_pressed() && !global.paused)
	{
		menu_open = true;
		selected = 0;
		dialog_open = false;
		typing = false;
		global.paused = true;
		global.save_open = true;
		audio_play_sound(snd_power, 1, false);
	}
	exit;
}

// ---- dialog showing ----
if (dialog_open)
{
	if (typing)
	{
		if (_confirm)
		{
			char_count = string_length(full_text);
			typing = false;
			exit;
		}

		type_timer++;
		if (type_timer >= type_speed)
		{
			type_timer = 0;
			char_count++;

			if (string_char_at(full_text, char_count) != " ")
			{
				audio_play_sound(snd_TXT1, 1, false);
			}

			if (char_count >= string_length(full_text)) typing = false;
		}
	}
	else
	{
		if (_cancel || _confirm)
		{
			dialog_open = false;
		}
	}
	exit;
}

// ---- choosing ITEM / STAT / CELL ----
if (_cancel)
{
	audio_play_sound(snd_select, 1, false);
	menu_open = false;
	global.paused = false;
	global.save_open = false;
	exit;
}

var _n = array_length(options);
if (_up)
{
	selected = (selected - 1 + _n) mod _n;
	audio_play_sound(snd_guimove, 1, false);
}
if (_down)
{
	selected = (selected + 1) mod _n;
	audio_play_sound(snd_guimove, 1, false);
}

if (_confirm)
{
	audio_play_sound(snd_select, 1, false);

	dialog_open = true;
	typing = true;
	char_count = 0;
	type_timer = 0;
}