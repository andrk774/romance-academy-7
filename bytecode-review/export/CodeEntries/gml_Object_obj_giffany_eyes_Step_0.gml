if (anim == 1)
{
    if (close == 1)
    {
        image_speed = 1;
        if (image_index == 3)
        {
            close = 0;
        }
    }
    if (close == 0)
    {
        image_speed = -1;
        if (image_index == 0)
        {
            alarm_set(0, random_range(240, 330));
            anim = 0;
            image_speed = 0;
        }
    }
}
