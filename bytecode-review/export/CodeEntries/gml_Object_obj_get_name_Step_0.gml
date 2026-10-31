if (active == 1)
{
    if (set == 1)
    {
        ini_open("interfaz.ini");
        global.idioma = ini_read_string("Interfaz", "Idioma", "ES");
        ini_close();
        if (global.idioma == "ES")
        {
            nombre = "Ingresa tu nombre:";
            confirmacion = "Presione ENTER para confirmar.";
        }
        else if (global.idioma == "EN")
        {
            nombre = "Enter your name:";
            confirmacion = "Press ENTER to confirm.";
        }
        else if (global.idioma == "RU")
        {
            nombre = "Введите свое имя:";
            confirmacion = "Нажмите ENTER для подтверждения.";
        }
        else
        {
            nombre = "Digite seu nome:";
            confirmacion = "Pressione ENTER para confirmar.";
        }
        set = 0;
    }
    lenght = string_length(Text);
    if (keyboard_check(vk_space))
    {
        keyboard_string = Text;
    }
    if (keyboard_check(vk_backspace))
    {
        confirmado = 0;
        image_blend = c_white;
        set = 1;
        save = 0;
    }
    if (lenght < 6)
    {
        Text = string_copy(keyboard_string, 0, 6);
    }
    else if (!keyboard_check(vk_backspace))
    {
        keyboard_string = Text;
    }
    else
    {
        Text = string_copy(keyboard_string, 0, 6);
    }
    if (confirmado == 1)
    {
        image_blend = c_orange;
    }
}
