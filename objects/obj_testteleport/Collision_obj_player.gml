if (global.paused) exit;

if (instance_exists(obj_testtp_room1))
{
    other.x = obj_testtp_room1.x;
    other.y = obj_testtp_room1.y;
}
else
{
    room_goto(rm_test2);
}