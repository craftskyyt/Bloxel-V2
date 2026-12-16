// freeze the player while the pause menu is open
if (variable_global_exists("paused") && global.paused)
{
	image_speed = 0;
	exit;
}

// Movement / control
var up_key = key_up()
var down_key = key_down()
var left_key = key_left()
var right_key = key_right()

// run / walk
if (key_sprint()){
	move_spd = run_spd
} else{
	move_spd = walk_spd
}

xspd = (right_key - left_key) * move_spd
yspd = (down_key - up_key) * move_spd

// collisions (skipped entirely when noclip is on)
if (!(variable_global_exists("noclip") && global.noclip))
{
	// Horizontal collision
	var count = instance_number(obj_collider);

	for (var i = 0; i < count; i++)
	{
	    var wall = instance_find(obj_collider, i);

	    if (wall != noone)
	    {
	        var enabled = true;

	        if (variable_instance_exists(wall, "can_collide"))
	            enabled = wall.can_collide;

	        if (enabled && place_meeting(x + xspd, y, wall))
	        {
	            xspd = 0;
	            break;
	        }
	    }
	}

	// Vertical collision
	count = instance_number(obj_collider);

	for (var i = 0; i < count; i++)
	{
	    var wall = instance_find(obj_collider, i);

	    if (wall != noone)
	    {
	        var enabled = true;

	        if (variable_instance_exists(wall, "can_collide"))
	            enabled = wall.can_collide;

	        if (enabled && place_meeting(x, y + yspd, wall))
	        {
	            yspd = 0;
	            break;
	        }
	    }
	}
}

x += xspd
y += yspd

// animate
var hdir = right_key - left_key;
var vdir = down_key - up_key;

if (hdir > 0){
	sprite_index = spr_charewr
} else if (hdir < 0){
	sprite_index = spr_charewl
} else if (vdir > 0){
	sprite_index = spr_charewd
} else if (vdir < 0){
	sprite_index = spr_charewu
}

if (hdir != 0 or vdir != 0){
	image_speed = 1
} else{
	image_speed = 0
	image_index = 0
}

//dont shake!
x = round(x);
y = round(y);

// keep track of facing direction
if (sprite_index == spr_charewd){
	facing_direction = 2
}
if (sprite_index == spr_charewu){
	facing_direction = 3
}
if (sprite_index == spr_charewr){
	facing_direction = 0
}
if (sprite_index == spr_charewl){
	facing_direction = 1
}