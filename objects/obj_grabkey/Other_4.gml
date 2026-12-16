// if this key was already collected earlier, don't even bother placing it
if (variable_global_exists("collected_keys") && variable_instance_exists(id, "target_key_id")
    && array_contains(global.collected_keys, target_key_id))
{
	instance_destroy();
	exit;
}

// gather every obj_d4_chestnothing currently in this room
var _chests = [];
with (obj_d4_chestnothing)
{
	array_push(_chests, id);
}

// pick one at random and take its spot
if (array_length(_chests) > 0)
{
	var _pick = _chests[irandom(array_length(_chests) - 1)];

	x = _pick.x;
	y = _pick.y;

	// remove that decoy chest so there isn't a duplicate sitting in the same spot
	instance_destroy(_pick);
}