if (comenzar == 1)
{
    y = 512;
    x = 425;
    alarm_set(0, 60);
    audio_play_sound(snd_ladridos, 1, false);
    comenzar = 0;
}
