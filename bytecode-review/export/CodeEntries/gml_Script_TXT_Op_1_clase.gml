if (global.idioma == "ES")
{
    text[0] = "Oh, ya veo...";
    text[1] = "Hmmm... Entonces...";
    text[2] = "¡Ya se! ¡Vamos a preguntar!";
    text[3] = "Tengo tiempo libre de todas formas.";
    text[4] = "¿Que dices?";
}
else if (global.idioma == "EN")
{
    text[0] = "Oh now I see...";
    text[1] = "Hmmm ... Then ...";
    text[2] = "I know! Let's ask!";
    text[3] = "I have free time anyway.";
    text[4] = "How about?";
}
else if (global.idioma == "RU")
{
    text[0] = "О, я вижу ...";
    text[1] = "Хм ... Тогда ...";
    text[2] = "Я знаю! Давайте спросим!";
    text[3] = "У меня есть свободное время, так или иначе.";
    text[4] = "Что ты думаешь?";
}
else
{
    text[0] = "Oh, eu vejo ...";
    text[1] = "Hmmm ... Então ...";
    text[2] = "Eu sei! Vamos perguntar!";
    text[3] = "Eu tenho tempo livre de qualquer maneira.";
    text[4] = "o que você acha";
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
