function dialogue_start(_queue)
{
    if (global.paused) return; // another menu or dialogue is already open

    if (!instance_exists(obj_dialogue)) instance_create_depth(0, 0, 0, obj_dialogue);

    with (obj_dialogue)
    {
        dialogue_queue = _queue;
        queue_index = -1;
        dialogue_active = true;
        start_timer = 0;   // only delays the very first page

        global.paused = true;
        global.save_open = true;

        dialogue_next_page();
    }
}

function dialogue_next_page()
{
    queue_index++;

    if (queue_index >= array_length(dialogue_queue))
    {
        dialogue_active = false;
        global.paused = false;
        global.save_open = false;
        exit;
    }

    var _page = dialogue_queue[queue_index];

    full_text = _page.text;
    cur_portrait = variable_struct_exists(_page, "portrait") ? _page.portrait : -1;
    char_count = 0;
    typing = true;
    type_timer = 0;
    advance_ready = false;
}