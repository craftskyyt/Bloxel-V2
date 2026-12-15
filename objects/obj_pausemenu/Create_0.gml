display_set_gui_size(320, 240);

menu_open = false;
selected = 0;
message = "";
options = ["LOAD SAVE", "RESUME", "EXIT"];

global.paused = false;
global.save_open = false;
if (!variable_global_exists("playtime")) global.playtime = 0;

// box with white border + black inside
draw_box = function(_x1, _y1, _x2, _y2)
{
    draw_set_color(c_white);
    draw_rectangle(_x1, _y1, _x2, _y2, false);
    draw_set_color(c_black);
    draw_rectangle(_x1 + 2, _y1 + 2, _x2 - 2, _y2 - 2, false);
};

// heart sprite (set its origin to Middle Center)
draw_heart = function(_x, _y)
{
    draw_sprite(spr_redheartgui, 0, _x, _y);
};