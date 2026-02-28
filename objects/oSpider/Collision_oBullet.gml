if (iFrames < 0)
{
    hp -= 1; 
    iFrames = 45;
}
if (hp < 1)
{
    if (isBoss = 1)
    {
        room_goto(Room4)
    }
    instance_destroy();
}