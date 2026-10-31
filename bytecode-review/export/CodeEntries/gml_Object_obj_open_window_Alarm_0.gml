if (os_type == os_windows)
{
    shell_do("open", "\"C:\\Windows\\explorer.exe\"");
    shell_do("open", working_directory + "\\Misc\\love u.txt");
    shell_do("open", working_directory + "\\Misc\\eye.gif");
    if (global.idioma == "ES")
    {
        shell_do("open", working_directory + "\\Misc\\hola.bat");
    }
    else
    {
        shell_do("open", working_directory + "\\Misc\\hi.bat");
    }
}
else
{
    audio_play_sound(snd_ladridos, 1, false);
}
alarm_set(1, 90);
