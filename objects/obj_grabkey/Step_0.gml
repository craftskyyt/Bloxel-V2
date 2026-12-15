if (place_meeting(x, y, obj_player)){
	if (key_select_pressed() && !global.paused && !talked){
		talked = true;

		if (!variable_global_exists("collected_keys")) global.collected_keys = [];

		// remember this specific key as collected (forever, as long as the array exists)
		if (!array_contains(global.collected_keys, target_key_id))
		{
			array_push(global.collected_keys, target_key_id);
		}

		// hide/remove any matching obj_key instance in the room right now
		with (obj_key)
		{
			if (key_id == other.target_key_id)
			{
				instance_destroy();
			}
		}

		dialogue_start([
			{ text: "* You've picked up the key." }
		]);
	}
}