if (place_meeting(x, y, obj_mouse) && mouse_check_button_pressed(mb_left) && image_alpha == 1)
{
    alpha = 0;
    audio_play_sound(snd_shine, 100, false);
}
if (alpha == 0 && image_alpha == 0)
{
    image_xscale = random_range(1, 4);
    image_yscale = image_xscale;
    x = irandom_range(25, 950);
    y = choose(irandom_range(20, 200), irandom_range(400, 580));
    alpha = 1;
}
if (alpha == 1 && image_alpha < 1)
{
    image_alpha += 0.05;
}
if (alpha == 0 && image_alpha > 0)
{
    image_alpha -= 0.05;
}
