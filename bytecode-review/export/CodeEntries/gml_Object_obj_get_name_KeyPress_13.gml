if (active == 1)
{
    if (Text == "")
    {
        image_blend = c_red;
        audio_play_sound(snd_error, 10, false);
        alarm_set(1, 60);
        (100006).alarm[0] = 60;
        (100006).image_index = 2;
    }
    else
    {
        if (confirmado == 0)
        {
            audio_play_sound(snd_ping, 10, false);
        }
        image_blend = c_orange;
        if (global.idioma == "ES")
        {
            confirmacion = "¿Estás seguro?, no podrás cambiarlo después.";
        }
        else if (global.idioma == "EN")
        {
            confirmacion = "Are you sure ?, can not change it later.";
        }
        else if (global.idioma == "RU")
        {
            confirmacion = "Вы уверены, что?, Не можете изменить его позже.";
        }
        else
        {
            confirmacion = "Tem certeza?, Não pode alterá-lo mais tarde.";
        }
        confirmado = 1;
        digit = ".";
        nombre = "";
    }
    if (save == 1 && Text != "")
    {
        (100006).alarm[0] = 60;
        (100006).image_index = 1;
        audio_play_sound(snd_select, 10, false);
        image_blend = c_lime;
        confirmacion = "";
        nombre = "";
        digit = ".";
        alarm_set(2, 90);
        ini_open("Interfaz.ini");
        ini_write_string("Datos", "Nombre", string_upper(Text));
        ini_close();
        active = 0;
    }
}
