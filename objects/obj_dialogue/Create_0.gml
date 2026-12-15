dialogue_active = false;
dialogue_queue = [];
queue_index = -1;

cur_portrait = -1;
full_text = "";
char_count = 0;
typing = false;
type_timer = 0;
type_speed = 2;          // frames per letter
start_delay = 10;        // frames to wait before the FIRST letter of the FIRST page starts
start_timer = 0;
advance_ready = false;

draw_box = function(_x1, _y1, _x2, _y2)
{
    draw_set_color(c_white);
    draw_rectangle(_x1, _y1, _x2, _y2, false);
    draw_set_color(c_black);
    draw_rectangle(_x1 + 3, _y1 + 3, _x2 - 3, _y2 - 3, false);
};