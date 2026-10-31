if (global.idioma == "ES")
{
    text[0] = "Ja Ja.";
    text[1] = "Eres divertido.";
}
else if (global.idioma == "EN")
{
    text[0] = "Haha.";
    text[1] = "You are so funny.";
}
else if (global.idioma == "RU")
{
    text[0] = "Ja Ja.";
    text[1] = "Ты такой смешной.";
}
else
{
    text[0] = "Ja Ja.";
    text[1] = "Você é muito divertido.";
}
voz = 0;
final = 1;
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
comenzar = 1;
obj_gf_chibi.image_index = 3;
