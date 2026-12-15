

if (place_meeting(x, y, obj_player))
{
if (key_select_pressed() && !global.paused && !talked)
{
talked = true;
dialogue_start([
{ text: "* It's a dusty old sign." },
{ text: "* You can't quite make out what it says." }
]);
}
}
else
{
talked = false; // player walked away, so it can fire again next time
}
