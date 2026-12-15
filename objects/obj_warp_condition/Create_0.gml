talked = false; // only affects the "locked" dialogue, not the warp itself

// ---- Set these per-instance via Creation Code in the room ----
if (!variable_instance_exists(id, "required_key_id")) required_key_id = "key_default";

target_x = 220
target_y = 205
target_room = rm_papyrus
facing = 3

// 0 = right
// 1 = left
// 2 = down
// 3 = up

// ---- Locked message text (optional override per-instance) ----
if (!variable_instance_exists(id, "locked_line1")) locked_line1 = "* This door is locked...";
if (!variable_instance_exists(id, "locked_line2")) locked_line2 = "* A key is required.";