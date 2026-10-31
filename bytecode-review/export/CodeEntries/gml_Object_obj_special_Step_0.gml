if (image_index > 37)
{
    image_index = 38;
    audio_stop_all();
}
if (obj_camera.view_radius >= 200)
{
    image_speed = 1;
    if (!audio_exists(snd_special))
    {
        audio_play_sound(snd_special, 1000, false);
    }
}
