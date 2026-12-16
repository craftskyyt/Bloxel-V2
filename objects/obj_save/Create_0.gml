gui_open = false;
state = 0;   // 0 = choosing, 1 = file saved
sel = 0;
options = ["Save", "Return"];

// ---- AUTO LOCATION ----
// Left side = the room's asset name, right side = the text shown in the save box.
// Add a line for each room in your game.
var _names = {
    rm_papyrus:      "Papyrus' Room",
    rm_underground:  "Underground",
    rm_template:     "Template Room",
    rm_test1:        "Test Room 1",
    rm_test2:        "Test Room 2",
	rm_pprstorage: "Papyrus's Storage room",
	rm_outside: "Outside",
	rm_outside_town: "Snowdin"
};

var _key = room_get_name(room);
if (variable_struct_exists(_names, _key)) location_name = _names[$ _key];
else location_name = _key;   // if the room isn't in the list, show its asset name

// Text shown after saving
saved_text = "File saved.";

// To override either text for ONE save point, put this in that instance's
// Creation Code in the room (it runs after this event):
//   location_name = "Waterfall - Trash Zone";
//   saved_text = "Your determination grows.";

if (!variable_global_exists("playtime"))  global.playtime = 0;
if (!variable_global_exists("save_open")) global.save_open = false;
if (!variable_global_exists("paused"))    global.paused = false;

draw_box = function(_x1, _y1, _x2, _y2)
{
    draw_set_color(c_white);
    draw_rectangle(_x1, _y1, _x2, _y2, false);
    draw_set_color(c_black);
    draw_rectangle(_x1 + 2, _y1 + 2, _x2 - 2, _y2 - 2, false);
};

draw_heart = function(_x, _y)
{
    draw_sprite(spr_redheartgui, 0, _x, _y);
};