if (admin_state == 0) exit;

draw_set_font(fnt_determination);
draw_set_halign(fa_left);
draw_set_valign(fa_middle);

if (admin_state == 1) // passcode entry
{
	var _bx1 = 30, _by1 = 90, _bx2 = 290, _by2 = 150;
	draw_box(_bx1, _by1, _bx2, _by2);

	draw_set_color(wrong_flash > 0 ? c_red : c_white);
	draw_text(_bx1 + 14, _by1 + 20, "Enter code:");
	draw_text(_bx1 + 14, _by1 + 40, input_string + "_");
}
else if (admin_state == 2) // panel
{
	var _bx1 = 60, _by1 = 60, _bx2 = 260, _by2 = 190;
	draw_box(_bx1, _by1, _bx2, _by2);

	for (var i = 0; i < array_length(options); i++)
	{
		var _ty = _by1 + 24 + i * 24;

		draw_set_color(c_white);
		draw_text(_bx1 + 36, _ty, options[i]);

		if (i == 3) // show On/Off next to Toggle Noclip
		{
			draw_set_halign(fa_right);
			draw_text(_bx2 - 16, _ty, global.noclip ? "On" : "Off");
			draw_set_halign(fa_left);
		}

		if (i == sel) draw_heart(_bx1 + 20, _ty);
	}
}
else if (admin_state == 3) // warp input
{
	var _bx1 = 30, _by1 = 90, _bx2 = 290, _by2 = 160;
	draw_box(_bx1, _by1, _bx2, _by2);

	draw_set_color(c_white);
	draw_text(_bx1 + 14, _by1 + 16, "Room name:");
	draw_text(_bx1 + 14, _by1 + 36, warp_input + "_");

	if (warp_error != "")
	{
		draw_set_color(c_red);
		draw_text(_bx1 + 14, _by1 + 56, warp_error);
	}
}

draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_font(-1);