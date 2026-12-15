if (!menu_open) exit;
//something
draw_set_font(fnt_determination); // change to your font's name
draw_set_halign(fa_left);
draw_set_valign(fa_middle);

// menu box (top left)
var _bh = 14 + array_length(options) * 20;
draw_box(16, 16, 140, 16 + _bh);

for (var i = 0; i < array_length(options); i++)
{
    var _ty = 30 + i * 20;

    draw_set_color(c_white);
    draw_text(46, _ty, options[i]);

    if (i == selected) draw_heart(32, _ty);
}

// message box at the bottom
if (message != "")
{
    draw_box(16, 168, 304, 224);
    draw_set_color(c_white);
    draw_set_valign(fa_top);
    draw_text_ext(30, 178, "* " + message, 14, 260);
}

// reset draw settings
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_font(-1);