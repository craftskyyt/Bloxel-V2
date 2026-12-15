var _left    = keyboard_check_pressed(vk_left);
var _right   = keyboard_check_pressed(vk_right);
var _confirm = keyboard_check_pressed(vk_enter) || keyboard_check_pressed(ord("Z"));
var _cancel  = keyboard_check_pressed(ord("X"));

// ---- GUI closed: press Z while touching the save point to open it ----
if (!gui_open)
{
    if (place_meeting(x, y, obj_player) && keyboard_check_pressed(ord("Z")) && !global.paused)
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
    // move between Save and Return
    if (_left || _right)
    {
        sel = (sel + 1) mod 2;
        audio_play_sound(snd_guimove, 1, false);
    }

    if (_cancel) // back out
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
            ini_close();

            audio_play_sound(snd_save, 1, false); // only plays when Save is pressed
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
        // no sound when closing after saving
        gui_open = false;
        global.paused = false;
        global.save_open = false;
    }
}