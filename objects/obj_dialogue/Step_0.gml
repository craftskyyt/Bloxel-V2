if (!dialogue_active) exit;

// wait before the first letter of the whole dialogue starts
if (start_timer < start_delay)
{
    start_timer++;
    exit;
}

if (typing)
{
    if (key_select_pressed())
    {
        // skip to the end of this line
        char_count = string_length(full_text);
        typing = false;
        advance_ready = true;
    }
    else
    {
        type_timer++;
        if (type_timer >= type_speed)
        {
            type_timer = 0;
            char_count++;

            if (string_char_at(full_text, char_count) != " ")
            {
                audio_play_sound(snd_TXT1, 1, false);
            }

            if (char_count >= string_length(full_text))
            {
                typing = false;
                advance_ready = true;
            }
        }
    }
}
else
{
    if (key_select_pressed())
    {
        // no sound when advancing to the next page or closing the dialogue
        dialogue_next_page();
    }
}