room_goto(target_room)
obj_player.x = target_x
obj_player.y = target_y

// Facing

if(facing = 0){
	obj_player.sprite_index = spr_charewr
}

if(facing = 1){
	obj_player.sprite_index = spr_charewl
}

if(facing = 2){
	obj_player.sprite_index = spr_charewd
}

if(facing = 3){
	obj_player.sprite_index = spr_charewu
}

//fade out
image_speed = -1