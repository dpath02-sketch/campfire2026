cooldown -= 1
sY += cGravity;
iX = keyboard_check(ord("D")) - keyboard_check(ord("A"));
if (place_meeting(x, y + 1, layer_tilemap_get_id("collision")))
{
    sY = 0;
    if (keyboard_check(ord("W")))
    {
        sY = -1 * cJumpPower;
    }
}
else
{
	iY = 0
}
sX += iX * cAccel;
sX *= cFriction;
sY *= cFriction;
if (abs(sX) < 4.5 && not (keyboard_check(ord("D")) or keyboard_check(ord("A"))))
{
    sX = 0;
}
move_and_collide(sX, sY, layer_tilemap_get_id("collision"));
if (keyboard_check(ord("D")))
{
    sprite_index = Spr_BobR;
}
else if (keyboard_check(ord("A")))
{
	sprite_index = Spr_BobL;
}
if (x > room_width)
{
    room_goto(room_next(room));
}
else if (x < 0)
{
	room_goto(room_previous(room));
}
if (y > room_height)
{
    room_goto(room);
}
if (mouse_check_button(1) && cooldown < 0)
{ 
    instance_create_layer(x, y, "Instances", oBullet);
    cooldown = 45;
}