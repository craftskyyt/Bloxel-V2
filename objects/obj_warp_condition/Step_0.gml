if (place_meeting(x, y, obj_player))
{
	if (key_select_pressed() && !global.paused)
	{
		if (!variable_global_exists("collected_keys")) global.collected_keys = [];

		if (array_contains(global.collected_keys, required_key_id))
		{
			// key collected: warp
			global.load_x = target_x;
			global.load_y = target_y;
			global.load_facing = facing;
			global.load_pending = true;

			if (!instance_exists(obj_transition)) instance_create_layer(0, 0, "Instances", obj_transition);

			var _room_target = target_room;

			with (obj_transition)
			{
				target_room = other.target_room;
				spawn_player = false; // player already exists, just moving rooms
				state = 1;
			}
		}
		else if (!talked)
		{
			// key not collected: show the locked message once per visit
			talked = true;

			dialogue_start([
				{ text: locked_line1 },
				{ text: locked_line2 }
			]);
		}
	}
}
else
{
	talked = false; // reset so the message can show again next time they approach
}