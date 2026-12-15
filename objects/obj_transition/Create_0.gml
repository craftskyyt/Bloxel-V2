persistent = true;   // survives the room change so it can fade back in

alpha = 0;
state = 0;           // 0 = idle, 1 = fading out, 2 = fading in
target_room = -1;
spawn_player = false;
fade_speed = 0.04;   // bigger = faster