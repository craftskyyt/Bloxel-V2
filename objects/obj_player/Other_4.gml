if (variable_global_exists("load_pending") && global.load_pending)
{
    x = global.load_x;
    y = global.load_y;
    facing_direction = global.load_facing;
    global.load_pending = false;
}