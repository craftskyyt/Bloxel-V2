var _w  = sprite_get_width(sprite_index);
var _ox = x - sprite_get_xoffset(sprite_index) * image_xscale;
var _oy = y - sprite_get_yoffset(sprite_index) * image_yscale;

for (var i = 0; i < option_count; i++)
{
	// selected line eases out, the others ease back
	var _target = (i == image_index) ? pop_amount : 0;
	pop[i] += (_target - pop[i]) * 0.25;

	draw_sprite_part_ext(
		sprite_index, image_index,
		0, i * row_h, _w, row_h,
		_ox + pop[i], _oy + i * row_h * image_yscale,
		image_xscale, image_yscale, c_white, 1
	);
}