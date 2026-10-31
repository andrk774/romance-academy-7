if (global.idioma == "ES")
{
    text[0] = "Me gustan las cosas lindas, como los gatitos y los perritos.";
    text[1] = "¿Y a ti?";
}
else if (global.idioma == "EN")
{
    text[0] = "I like nice things, like kittens and puppies.";
    text[1] = "And you?";
}
else if (global.idioma == "RU")
{
    text[0] = "Я люблю красивые вещи, как котята и щенки.";
    text[1] = "А ты?";
}
else
{
    text[0] = "Eu gosto de coisas agradáveis, como gatos e cachorros.";
    text[1] = "E você?";
}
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
voz = 0;
comenzar = 1;
scr_save();
AF = scr;
