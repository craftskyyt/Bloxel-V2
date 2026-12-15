if (!dialogue_active) exit;

draw_set_font(fnt_determination);
draw_set_halign(fa_left);
draw_set_valign(fa_top);

var _bx1 = 16, _by1 = 150, _bx2 = 304, _by2 = 224;
draw_box(_bx1, _by1, _bx2, _by2);

var _text_x = _bx1 + 16;

// portrait on the left (optional)
if (cur_portrait != -1)
{
    var _pw = sprite_get_width(cur_portrait);
    var _px = _bx1 + 14 + _pw / 2;
    var _py = _by1 + (_by2 - _by1) / 2;

    draw_sprite(cur_portrait, 0, _px, _py);
    _text_x = _px + _pw / 2 + 14;
}

draw_set_color(c_white);
draw_text_ext(_text_x, _by1 + 14, string_copy(full_text, 1, char_count), string_height("M") + 6, _bx2 - _text_x - 10);

// blinking continue arrow once the line has finished typing
if (advance_ready && !typing && (current_time div 400) mod 2 == 0)
{
    draw_triangle(_bx2 - 22, _by2 - 18, _bx2 - 12, _by2 - 18, _bx2 - 17, _by2 - 8, false);
}

draw_set_color(c_white);
draw_set_font(-1);