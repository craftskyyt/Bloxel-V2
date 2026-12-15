// ease toward the final position
y += (target_y - y) * 0.12;

if (abs(target_y - y) < 0.5)
{
	y = target_y;
}