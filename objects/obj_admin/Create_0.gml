admin_state = 0;   // 0 = closed, 1 = entering passcode, 2 = panel open, 3 = warp input
correct_code = "AllCreditGoToTobyFoxForTheAmazingSprite";
input_string = "";
wrong_flash = 0;

sel = 0;
options = ["Unlock All Keys", "Reset Playtime", "Warp To Room", "Toggle Noclip", "Close"];

warp_input = "";
warp_error = "";

if (!variable_global_exists("noclip")) global.noclip = false;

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