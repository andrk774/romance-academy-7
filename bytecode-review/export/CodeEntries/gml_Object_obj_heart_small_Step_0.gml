if (room != rm_idiom)
{
    if (tipo == "Points")
    {
        if (pos == 1)
        {
            x = obj_hud_text.h_x1 + 4;
            y = 125;
        }
        else
        {
            x = obj_hud_text.h_x2 - 4;
            y = 125;
        }
    }
}
else
{
    gravity = 0.1;
    image_alpha -= 0.025;
}
if (image_alpha == 0)
{
    instance_destroy();
}
