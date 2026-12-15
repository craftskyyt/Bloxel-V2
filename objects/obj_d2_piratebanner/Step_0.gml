

if (place_meeting(x, y, obj_player))
{
if (key_select_pressed() && !global.paused && !talked)
{
talked = true;
dialogue_start([
{ text: "* A cool Pirate banner." },
{ text: "* In the back, It says 'Property of coolest guy'." }
]);
}
}
else
{
talked = false; // player walked away, so it can fire again next time
}
