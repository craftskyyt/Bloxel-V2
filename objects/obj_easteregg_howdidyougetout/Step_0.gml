

if (place_meeting(x, y, obj_player))
{
if (key_select_pressed() && !global.paused && !talked)
{
talked = true;
dialogue_start([
{ text: "* It's empty..." },
{ text: "* But wait.." },
{ text: "? How did you get out here?" }
]);
}
}
else
{
talked = false; // player walked away, so it can fire again next time
}
