if (global.idioma == "ES")
{
    text[0] = "¡Muchas gracias!, eres tan amable.";
    text[1] = "Y dime, ¿de qué te gustaría hablar ahora?";
}
else if (global.idioma == "EN")
{
    text[0] = "Thank you !, so kind.";
    text[1] = "And tell me, what you want to talk now?";
}
else if (global.idioma == "RU")
{
    text[0] = "Спасибо!, Так добро.";
    text[1] = "И скажите мне, что вы хотите сейчас говорить?";
}
else
{
    text[0] = "Obrigado!, Tão amável.";
    text[1] = "E diga-me, o que você quer falar agora?";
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
voz = 0;
sonido[0] = 4;
sonido[1] = 5;
saltar = 0;
chibi = 1;
if (audio_exists(sonido[linea]))
{
}
comenzar = 1;
scr_save();
AF = scr;
