if (!menu_open) exit;

draw_set_font(fnt_determination);
draw_set_halign(fa_left);
draw_set_valign(fa_middle);

// ---- ITEM / STAT / CELL box (auto-sized to the font) ----
var _line_h = string_height("M") + 8;   // height of one row
var _max_w = 0;
for (var i = 0; i < array_length(options); i++)
{
    _max_w = max(_max_w, string_width(options[i]));
}

var _pad = 14;          // space between the border and the contents
var _heart_space = 24;  // room for the heart on the left

var _bx1 = 16;
var _by1 = 16;
var _bx2 = _bx1 + _pad + _heart_space + _max_w + _pad;
var _by2 = _by1 + _pad + array_length(options) * _line_h + _pad - 8;

draw_box(_bx1, _by1, _bx2, _by2);

for (var i = 0; i < array_length(options); i++)
{
    var _ty = _by1 + _pad + _line_h / 2 + i * _line_h - 2;

    draw_set_color(c_white);
    draw_text(_bx1 + _pad + _heart_space, _ty, options[i]);

    // heart only while choosing
    if (!dialog_open && i == selected) draw_heart(_bx1 + _pad + 6, _ty);
}

// ---- dialog box at the bottom ----
if (dialog_open)
{
    draw_box(16, 168, 304, 224);

    draw_set_color(c_white);
    draw_set_valign(fa_top);
    draw_text_ext(30, 180, string_copy(full_text, 1, char_count), string_height("M") + 4, 260);
}

// reset draw settings
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_font(-1);