// if a player already exists (persistent from before), this new copy is a duplicate
if (instance_number(obj_player) > 1)
{
	instance_destroy();
	exit;
}


// Define Var
xspd = 0
ysp = 0

move_spd = 2
walk_spd = 3
run_spd = 5

facing_direction = 2