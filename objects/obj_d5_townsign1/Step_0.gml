

if (place_meeting(x, y, obj_player))
{
if (key_select_pressed() && !global.paused && !talked)
{
talked = true;
dialogue_start([
{ text: "* Once the time barrier has fallen..." },
{ text: "* There's no coming back from it." }
]);
}
}
else
{
talked = false; // player walked away, so it can fire again next time
}
