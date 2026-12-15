

if (place_meeting(x, y, obj_player))
{
if (key_select_pressed() && !global.paused && !talked)
{
talked = true;
dialogue_start([
{ text: "* This door is locked..." },
{ text: "* A key is required to open this door." }
]);
}
}
else
{
talked = false; // player walked away, so it can fire again next time
}
