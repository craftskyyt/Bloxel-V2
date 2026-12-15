image_speed = 0;
image_index = 0;
started = false;

image_xscale = 0.5;
image_yscale = 0.5;

target_x = x;
x = target_x - 400;
sliding = true;
slide_delay = 25;

option_count = 5;   // Continue, Reset, Settings, Extras, Credits
row_h = sprite_get_height(sprite_index) / option_count;
pop_amount = 10;
pop = array_create(option_count, 0);