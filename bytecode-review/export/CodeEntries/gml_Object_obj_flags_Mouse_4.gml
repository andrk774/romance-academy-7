if (os_type != os_android)
{
    audio_play_sound(snd_ping, 10, false);
    (100006).alarm[0] = 60;
    (100006).image_index = 1;
    ini_open("Interfaz.ini");
    ini_write_string("Interfaz", "Idioma", idioma);
    ini_close();
    instance_create_depth(235, 240, depth - 5, obj_get_name);
    instance_destroy(obj_flags);
}
else
{
    audio_play_sound(snd_select, 10, false);
    (100006).alarm[0] = 60;
    (100006).image_index = 1;
    alarm_set(0, 90);
    ini_open("Interfaz.ini");
    ini_write_string("Interfaz", "Idioma", idioma);
    ini_close();
}
