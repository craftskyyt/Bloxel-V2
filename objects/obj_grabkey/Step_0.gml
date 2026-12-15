

if (place_meeting(x, y, obj_player)){
	if (key_select_pressed() && !global.paused && !talked){
		talked = true;
		dialogue_start([
			{ text: "* You see the key." },
			{ text: "* Key has been picked up." }
		]);
	}
} else{
	talked = false; // player walked away, so it can fire again next time
}
