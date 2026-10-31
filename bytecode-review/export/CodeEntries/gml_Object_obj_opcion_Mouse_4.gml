if (x == 480 && interactive == 1)
{
    if (no_wrong == 0)
    {
        if (correcto == 1)
        {
            image_index = 2;
            audio_play_sound(snd_correct, 10, false);
            scr_cat_creation(5);
            alarm_set(0, 60);
            obj_gf_chibi.image_index = 1;
            scr_save();
        }
        else
        {
            image_index = 3;
            audio_play_sound(snd_fail, 10, false);
            audio_pause_sound(mus_game);
            alarm_set(0, 60);
            obj_opcion.interactive = 0;
            obj_gf_chibi.image_index = 2;
        }
        interactive = 0;
    }
    else
    {
        script_execute(asset_get_index(script));
        alarm_set(0, 1);
        scr_save();
    }
}
