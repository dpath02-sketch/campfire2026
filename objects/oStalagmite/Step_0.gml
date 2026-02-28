if (cNumber > 0)
{
    cNumber -= 1;
}
else
{
	ready = true
}
if (ready)
{
    sY += 2;
    sY *= 0.95
    y += sY;
    if (y > 1080)
    {
        y = origin;
        sY = 0;
        cNumber = origintimer;
        ready = false
    }
}