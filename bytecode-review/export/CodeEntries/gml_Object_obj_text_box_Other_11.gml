if (comenzar == 1)
{
    text_draw = string_copy(text[linea], 0, caracteres);
    global.letra = string_char_at(text[linea], caracteres);
    if (caracteres < string_length(text[linea]))
    {
        caracteres += velocidad;
    }
    else
    {
        caracteres = string_length(text[linea]);
    }
    if (mouse_check_button_pressed(mb_left) && linea != final)
    {
        if (caracteres == string_length(text[linea]))
        {
            linea++;
            caracteres = 0;
            if (sonido[linea] != undefined)
            {
                audio_play_sound(sonido[linea], 100, false);
            }
        }
        else if (saltar == 1)
        {
            caracteres = string_length(text[linea]);
        }
    }
    if (caracteres == string_length(text[linea]) && linea != final)
    {
        if (!mouse_check_button_pressed(mb_left))
        {
            instance_create_depth(x, y, depth - 1, obj_SPACE);
        }
    }
    else if (instance_exists(obj_SPACE))
    {
        instance_destroy(obj_SPACE);
    }
    if (linea == final && caracteres == string_length(text[linea]) && fin_m == 1)
    {
        AF_script = "AF_" + scr;
        if (script_exists(asset_get_index(AF_script)))
        {
            script_execute(asset_get_index(AF_script));
            fin_m = 0;
        }
    }
}
