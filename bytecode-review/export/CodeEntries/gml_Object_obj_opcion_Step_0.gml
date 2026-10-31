if (no_wrong == 0)
{
    script = "A_Correct_bt_" + scr;
}
if (activo == 1)
{
    if (x != 480)
    {
        x -= 10;
    }
    if (mus_play == 1)
    {
        if (audio_is_playing(mus_game) == 0)
        {
            audio_play_sound(mus_game, 1, true);
        }
        mus_play = 0;
    }
}
else if (x != 840)
{
    x += 5;
}
else
{
    if (correcto == 1 && image_index == 2)
    {
        obj_opcion.interactive = 1;
        event_user(0);
    }
    if (image_index == 3)
    {
        event_user(0);
    }
}
