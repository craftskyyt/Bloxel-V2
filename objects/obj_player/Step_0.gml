// freeze the player while the pause menu is open
if (variable_global_exists("paused") && global.paused)
{
	image_speed = 0;
	exit;
}

// Movement / control

var up_key = keyboard_check(vk_up)
var down_key = keyboard_check(vk_down)
var left_key = keyboard_check(vk_left)
var right_key = keyboard_check(vk_right)

// really movement now
if (keyboard_check(vk_shift) ){
	move_spd = run_spd
} else{
	move_spd = walk_spd
}

xspd = (right_key - left_key) * move_spd
yspd = (down_key - up_key) * move_spd

// collisions

if(place_meeting(x + xspd, y, obj_collider)){
	
	xspd = 0
	
}

if(place_meeting(x, y + yspd, obj_collider)){
	
	yspd = 0
	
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