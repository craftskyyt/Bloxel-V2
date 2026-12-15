if (sliding || started) exit;

if (image_index != 0)
{
	image_index += -1;
}
else
{
	image_index = 3;
}

audio_play_sound(snd_guimove, 1, false);