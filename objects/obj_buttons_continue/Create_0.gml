image_speed = 0;
image_index = 0;
started = false;

// make the buttons smaller (1 = full size, 0.5 = half size)
image_xscale = 0.5;
image_yscale = 0.5;

// slide in from the left
target_x = x;
x = target_x - 400;
sliding = true;
slide_delay = 25;   // frames to wait so the logo arrives first

// selected button pops out
option_count = 5;                                          // Continue, Reset, Settings, Extras, Credits
row_h = sprite_get_height(sprite_index) / option_count;    // height of one line in the sprite
pop_amount = 10;                                           // how far the selected line moves (pixels)
pop = array_create(option_count, 0);