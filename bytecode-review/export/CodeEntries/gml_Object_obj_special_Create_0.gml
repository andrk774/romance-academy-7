alarm_set(0, 120);
image_speed = 0;
x = 825;
if (global.idioma == "ES")
{
    audio_play_sound(snd_special, 1000, false);
}
else
{
    audio_play_sound(snd_special_en, 1000, false);
    audio_sound_gain(snd_special_en, 2, 2880);
}
image_xscale = 5.75;
image_yscale = 3.5;
