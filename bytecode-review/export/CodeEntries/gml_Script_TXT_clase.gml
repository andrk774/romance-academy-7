if (global.idioma == "ES")
{
    text[0] = "¡Eso es adorable!";
    text[1] = "Oh, por cierto...";
    text[2] = "¿Debes ser nuevo en la escuela verdad?";
    text[3] = "Yo estoy en la clase 3-A, ¿Y tú?";
}
else if (global.idioma == "EN")
{
    text[0] = "That's adorable!";
    text[1] = "Oh by the way...";
    text[2] = "You must be new in the truth school?";
    text[3] = "I'm in Class 3-A, how about you?";
}
else if (global.idioma == "RU")
{
    text[0] = "Это восхитительно!";
    text[1] = "О, кстати ...";
    text[2] = "Вы должны быть новыми в школе правда?";
    text[3] = "Я в классе 3-А, как насчет вас?";
}
else
{
    text[0] = "Isso é adorável!";
    text[1] = "Oh, pelo caminho ...";
    text[2] = "Você deve ser novo na escola a verdade?";
    text[3] = "Eu sou da classe 3-A, e você?";
}
final = 3;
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
