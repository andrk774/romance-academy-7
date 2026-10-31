if (global.idioma == "ES")
{
    audio_play_sound(snd_programers, 100, false);
}
else
{
    audio_play_sound(snd_programers_en, 100, false);
    audio_sound_gain(snd_programers_en, 2, 10010);
    s = 0.5;
    spd = 0.75;
}
