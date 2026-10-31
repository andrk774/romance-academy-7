if (global.idioma == "ES")
{
    audio_play_sound(snd_no_soy, 100000000000, false);
}
else
{
    audio_play_sound(snd_no_soy_en, 100000000000, false);
    audio_sound_gain(snd_no_soy_en, 10, 2570);
}
image_xscale = 5;
image_yscale = 3.5;
x = 500;
alarm_set(0, 130);
layer_hspeed("Background", 0);
