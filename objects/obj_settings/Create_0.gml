settings_open = false;
sel = 0;
options = ["Master Volume", "Fullscreen", "Return"];

if (!variable_global_exists("master_volume")) global.master_volume = 1; // 0 to 1

draw_box = function(_x1, _y1, _x2, _y2)
{
	draw_set_color(c_white);
	draw_rectangle(_x1, _y1, _x2, _y2, false);
	draw_set_color(c_black);
	draw_rectangle(_x1 + 3, _y1 + 3, _x2 - 3, _y2 - 3, false);
};

draw_heart = function(_x, _y)
{
	draw_sprite(spr_redheartgui, 0, _x, _y);
};