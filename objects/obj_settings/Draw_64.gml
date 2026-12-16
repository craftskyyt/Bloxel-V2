if (!settings_open) exit;

draw_set_font(fnt_determination);
draw_set_halign(fa_left);
draw_set_valign(fa_middle);

var _bx1 = 40, _by1 = 60, _bx2 = 280, _by2 = 180;
draw_box(_bx1, _by1, _bx2, _by2);

var _row_h = 32;

for (var i = 0; i < array_length(options); i++)
{
	var _ty = _by1 + 24 + i * _row_h;

	draw_set_color(c_white);
	draw_text(_bx1 + 36, _ty, options[i]);

	if (i == sel) draw_heart(_bx1 + 20, _ty);

	// value shown on the right side of each row
	if (i == 0)
	{
		draw_set_halign(fa_right);
		draw_text(_bx2 - 16, _ty, string(round(global.master_volume * 100)) + "%");
		draw_set_halign(fa_left);
	}
	else if (i == 1)
	{
		draw_set_halign(fa_right);
		draw_text(_bx2 - 16, _ty, window_get_fullscreen() ? "On" : "Off");
		draw_set_halign(fa_left);
	}
}

draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_font(-1);