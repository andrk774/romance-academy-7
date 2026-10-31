if (global.idioma == "ES")
{
    text[0] = "Tranquilo, prueba otra vez.";
}
else if (global.idioma == "EN")
{
    text[0] = "That's okay , try again.";
}
else if (global.idioma == "RU")
{
    text[0] = "Тихий, попробуйте еще раз.";
}
else
{
    text[0] = "Calma, tente novamente.";
}
voz = 0;
final = 0;
if (global.idioma == "RU")
{
    fuente = 7;
}
else
{
    fuente = 6;
}
velocidad = 0.25;
sonido[0] = 13;
saltar = 0;
chibi = 1;
comenzar = 1;
