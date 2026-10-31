if (place_meeting(x, y, obj_mouse) && mouse_check_button_pressed(mb_left) && image_alpha == 1)
{
    audio_play_sound(snd_clack, 1, false);
    if (angle != 0)
    {
        angle = choose(angle + (irandom_range(360, 480) * 2), angle * -1);
    }
    else
    {
        angle = choose(9000, -9000);
    }
    decrease = irandom_range(7, 15);
}
if (decrease > 0)
{
    decrease -= 0.1;
}
if (image_angle > angle)
{
    image_angle -= decrease;
}
if (image_angle < angle)
{
    image_angle += decrease;
}
