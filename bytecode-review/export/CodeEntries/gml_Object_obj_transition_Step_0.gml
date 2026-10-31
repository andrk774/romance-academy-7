if (iniciar == 1)
{
    if (out == 0)
    {
        image_alpha -= 0.01;
    }
    else
    {
        image_alpha += 0.01;
    }
    if (image_alpha == 1 && out == 1)
    {
        audio_stop_all();
        room_goto_next();
    }
}
