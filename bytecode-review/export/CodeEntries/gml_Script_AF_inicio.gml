if (global.idioma == "ES")
{
    opcion_1 = "Por supuesto.";
    opcion_2 = "¡No puedo esperar!, ¡Tengamos una cita!";
    opcion_3 = "¡Hey mira un calamar!";
}
else if (global.idioma == "EN")
{
    opcion_1 = "Of course.";
    opcion_2 = "I can not wait !, Let's have a date!";
    opcion_3 = "Hey look a squid!";
}
else if (global.idioma == "RU")
{
    opcion_1 = "Конечно.";
    opcion_2 = "Я не могу ждать!, Давайте дату!";
    opcion_3 = "Эй, смотри кальмаров!";
}
else
{
    opcion_1 = "Claro.";
    opcion_2 = "Eu não posso esperar!, Vamos ter um encontro!";
    opcion_3 = "Ei, olha uma lula!";
}
scr = "inicio";
scr_opciones(3, opcion_1, opcion_2, opcion_3, scr);
scr_save();
