if (sliding || started) exit;

if (image_index != 3)
{
	image_index += 1;
}
else
{
	image_index = 0;
}

audio_play_sound(snd_guimove, 1, false);