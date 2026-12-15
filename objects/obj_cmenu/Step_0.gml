var _up      = keyboard_check_pressed(vk_up);
var _down    = keyboard_check_pressed(vk_down);
var _confirm = keyboard_check_pressed(vk_enter) || keyboard_check_pressed(ord("Z"));
var _cancel  = keyboard_check_pressed(ord("X"));

// ---- closed: press C to open (not while another menu is open) ----
if (!menu_open)
{
    if (keyboard_check_pressed(ord("C")) && !global.paused)
    {
        menu_open = true;
        selected = 0;
        dialog_open = false;
        typing = false;
        global.paused = true;
        global.save_open = true;   // also blocks Esc while this menu is open
        audio_play_sound(snd_power, 1, false);
    }
    exit;
}

// ---- dialog showing ----
if (dialog_open)
{
    if (typing)
    {
        // X is ignored while typing. Z skips the animation.
        if (_confirm)
        {
            char_count = string_length(full_text);
            typing = false;
            exit;
        }

        // type one letter every few frames
        type_timer++;
        if (type_timer >= type_speed)
        {
            type_timer = 0;
            char_count++;

            // play the letter sound (skip spaces)
            if (string_char_at(full_text, char_count) != " ")
            {
                audio_play_sound(snd_TXT1, 1, false);
            }

            if (char_count >= string_length(full_text)) typing = false;
        }
    }
    else
    {
        // animation finished: X or Z closes ONLY the dialog
        if (_cancel || _confirm)
        {
            dialog_open = false;
        }
    }
    exit;
}

// ---- choosing ITEM / STAT / CELL ----

// X closes the whole GUI (only reached when no dialog is open)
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

    // every button shows the same message for now
    dialog_open = true;
    typing = true;
    char_count = 0;
    type_timer = 0;
}