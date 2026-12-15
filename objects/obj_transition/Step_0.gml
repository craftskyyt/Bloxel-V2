if (state == 1) // fading to black
{
	alpha += fade_speed;

	if (alpha >= 1)
	{
		alpha = 1;

		// create the player while the screen is fully black
		if (spawn_player && !instance_exists(obj_player))
		{
			instance_create_layer(0, 0, "Instances", obj_player);
		}

		room_goto(target_room);
		state = 2;
	}
}
else if (state == 2) // fading into the new room
{
	alpha -= fade_speed;

	if (alpha <= 0)
	{
		alpha = 0;
		state = 0;
	}
}