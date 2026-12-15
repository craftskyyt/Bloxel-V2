display_set_gui_size(320, 240);

menu_open = false;
selected = 0;
options = ["ITEM", "STAT", "CELL"];

// dialog (typewriter) settings
dialog_open = false;
full_text = "* Feature coming soon";
char_count = 0;      // how many letters are showing
typing = false;
type_timer = 0;
type_speed = 2;      // frames per letter (higher = slower)

if (!variable_global_exists("paused"))    global.paused = false;
if (!variable_global_exists("save_open")) global.save_open = false;

draw_box = function(_x1, _y1, _x2, _y2)
{
    draw_set_color(c_white);
    draw_rectangle(_x1, _y1, _x2, _y2, false);
    draw_set_color(c_black);
    draw_rectangle(_x1 + 2, _y1 + 2, _x2 - 2, _y2 - 2, false);
};

draw_heart = function(_x, _y)
{
    draw_sprite(spr_redheartgui, 0, _x, _y);
};