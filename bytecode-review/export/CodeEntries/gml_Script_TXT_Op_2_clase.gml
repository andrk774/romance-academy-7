if (global.idioma == "ES")
{
    text[0] = "¡¿En Serio?!, ¡Wow! ";
    text[1] = "Estamos en la misma clase.";
    text[2] = "Espero que nos llevemos muy bien!";
}
else if (global.idioma == "EN")
{
    text[0] = "Seriously wow! ";
    text[1] = "We are in the same class.";
    text[2] = "Hope we get along very well!";
}
else if (global.idioma == "RU")
{
    text[0] = "Действительно? Отлично!";
    text[1] = "Мы в одном классе";
    text[2] = "Я надеюсь, что мы хорошо проведем время!";
}
else
{
    text[0] = "Realmente?!, Uau!";
    text[1] = "Estamos na mesma classe.";
    text[2] = "Eu espero que tomemos ótimo!";
}
final = 2;
if (global.idioma == "RU")
{
    fuente = 7;
}
else
{
    fuente = 6;
}
velocidad = 0.25;
saltar = 0;
chibi = 1;
voz = 0;
comenzar = 1;
scr_save();
AF = scr;
