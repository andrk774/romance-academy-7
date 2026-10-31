if (global.idioma == "ES")
{
    text[0] = "Bueno, este es el final de la demo.";
    text[1] = "Espero que te haya gustado estar conmigo.";
    text[2] = "Mi creador se esforzó mucho para esto.";
    text[3] = "Así que...";
    text[4] = "¡Gracias por jugar!";
}
else if (global.idioma == "EN")
{
    text[0] = "Well, this is the end of the demo.";
    text[1] = "I hope you found liked to be with me.";
    text[2] = "My creator worked hard for this.";
    text[3] = "So...";
    text[4] = "Thanks for playing!";
}
else if (global.idioma == "RU")
{
    text[0] = "Ну, это конец демки.";
    text[1] = "Я надеюсь, что вы нашли нравилось быть со мной.";
    text[2] = "Мой Создатель трудился для этого.";
    text[3] = "Так ...";
    text[4] = "Спасибо за игру!";
}
else
{
    text[0] = "Bem, esse é o fim da demo.";
    text[1] = "Eu espero que você encontrou gostava de estar comigo.";
    text[2] = "Meu criador trabalhou duro para isso.";
    text[3] = "Assim que...";
    text[4] = "Obrigado por jogar!";
}
voz = 0;
final = 4;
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
AF = scr;
comenzar = 1;
