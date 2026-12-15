if (!gui_open) exit;

draw_set_font(fnt_determination); // change to your font's name
draw_set_valign(fa_middle);

// playtime as minutes:seconds (like 86:58)
var _mins = floor(global.playtime / 60);
var _secs = floor(global.playtime) mod 60;
var _time = string(_mins) + ":" + (_secs < 10 ? "0" : "") + string(_secs);

// box
draw_box(40, 70, 280, 160);

// text turns yellow after saving
draw_set_color(state == 1 ? c_yellow : c_white);

// top row: playtime (right side)
draw_set_halign(fa_right);
draw_text(266, 88, _time);

// location line (auto detected, or set in Creation Code)
draw_set_halign(fa_left);
draw_text(54, 108, location_name);

// bottom row
if (state == 0)
{
    draw_set_color(c_white);
    draw_text(76, 138, options[0]);
    draw_text(170, 138, options[1]);

    if (sel == 0) draw_heart(64, 138);
    else          draw_heart(158, 138);
}
else
{
    draw_set_color(c_yellow);
    draw_text(54, 138, saved_text);
}

// reset draw settings
draw_set_color(c_white);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_font(-1);