// playtime counter (stops while any menu is open)
if (!global.paused) global.playtime += delta_time / 1000000;

var _up      = key_up_pressed();
var _down    = key_down_pressed();
var _confirm = key_select_pressed();
var _cancel  = key_cancel_pressed();

// open / close with Esc (not while the save GUI is open)
if (key_pause_pressed() && !global.save_open)
{
	menu_open = !menu_open;
	selected = 0;
	message = "";

	if (menu_open)
	{
		audio_play_sound(snd_power, 1, false);
		global.paused = true;
	}
	else
	{
		audio_play_sound(snd_select, 1, false);
		global.paused = false;
	}
	exit;
}

if (!menu_open) exit;

// dismiss message
if (message != "")
{
	if (_confirm || _cancel)
	{
		audio_play_sound(snd_select, 1, false);
		message = "";
	}
	exit;
}

// navigation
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

if (_cancel)
{
	audio_play_sound(snd_select, 1, false);
	menu_open = false;
	global.paused = false;
}
else if (_confirm)
{
	audio_play_sound(snd_select, 1, false);

if (selected == 0) // LOAD SAVE
{
    ini_open("bloxel.ini");
    if (ini_section_exists("Save1"))
    {
        global.load_x = ini_read_real("Save1", "x", 0);
        global.load_y = ini_read_real("Save1", "y", 0);
        global.load_facing = ini_read_real("Save1", "facing", 0);
        global.playtime = ini_read_real("Save1", "time", 0);

        var _keys_str = ini_read_string("Save1", "keys", "");
        global.collected_keys = string_to_keys(_keys_str);

        // read room by NAME and convert back to an index safely
        var _room_name = ini_read_string("Save1", "room", room_get_name(room));
        var _room_index = asset_get_index(_room_name);

        if (_room_index == -1 || !room_exists(_room_index))
        {
            // the saved room no longer exists (renamed/deleted) — fall back safely
            _room_index = rm_underground;
            message = "Save room missing, placed you at a safe spot.";
        }

        global.load_pending = true;
        ini_close();

        menu_open = false;
        global.paused = false;
        room_goto(_room_index);
    }
    else
    {
        ini_close();
        message = "No save found!";
    }
}
	else if (selected == 1) // RESUME
	{
		menu_open = false;
		global.paused = false;
	}
	else if (selected == 2) // EXIT
	{
		game_end();
	}
}