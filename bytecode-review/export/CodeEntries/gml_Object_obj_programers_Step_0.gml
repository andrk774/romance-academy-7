if (anim == 1)
{
    x = 512;
    y = 384;
    spd = s;
    image_alpha = 1;
    alarm_set(0, 15);
    anim = 0;
}
if (mini == 1)
{
    if (obj_camera.view_radius > -400)
    {
        obj_camera.view_radius -= 15;
    }
    else if (obj_camera.view_radius <= -400)
    {
        game_end();
    }
}
image_speed = spd;
