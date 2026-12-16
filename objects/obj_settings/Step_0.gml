if (!settings_open) exit;

var _up      = key_up_pressed();
var _down    = key_down_pressed();
var _left    = key_left_pressed();
var _right   = key_right_pressed();
var _confirm = key_select_pressed();
var _cancel  = key_cancel_pressed();

if (_cancel)
{
	audio_play_sound(snd_select, 1, false);
	settings_open = false;
	global.paused = false;
	global.save_open = false;
	exit;
}

var _n = array_length(options);
if (_up)
{
	sel = (sel - 1 + _n) mod _n;
	audio_play_sound(snd_guimove, 1, false);
}
if (_down)
{
	sel = (sel + 1) mod _n;
	audio_play_sound(snd_guimove, 1, false);
}

// Master Volume row: Left/Right adjusts
if (sel == 0 && (_left || _right))
{
	global.master_volume += _right ? 0.1 : -0.1;
	global.master_volume = clamp(global.master_volume, 0, 1);
	audio_master_gain(global.master_volume);
	audio_play_sound(snd_guimove, 1, false);
}

// Fullscreen row: Left/Right or Select toggles
if (sel == 1 && (_left || _right || _confirm))
{
	window_set_fullscreen(!window_get_fullscreen());
	audio_play_sound(snd_select, 1, false);
}

// Return row: Select closes
if (sel == 2 && _confirm)
{
	audio_play_sound(snd_select, 1, false);
	settings_open = false;
	global.paused = false;
	global.save_open = false;
}