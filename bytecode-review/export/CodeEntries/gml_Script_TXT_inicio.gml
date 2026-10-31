if (global.idioma == "ES")
{
    text[0] = "¡Oh!, ¿Hola que tal?";
    text[1] = "Mi nombre es Giffany.";
    text[2] = "Soy una estudiante universitaria.";
    text[3] = "¿Me ayudarías a cargar mis libros?";
}
else if (global.idioma == "EN")
{
    text[0] = "Oh !, Hello how are you?";
    text[1] = "My name is Giffany.";
    text[2] = "I am a university student.";
    text[3] = "You help me to carry my books?";
}
else if (global.idioma == "RU")
{
    text[0] = "О!, Привет, как ты?";
    text[1] = "Меня зовут Giffany.";
    text[2] = "Я студент колледжа.";
    text[3] = "Помоги мне нести мои книги?";
}
else
{
    text[0] = "Oh!, Olá, como vai você?";
    text[1] = "Meu nome é Giffany.";
    text[2] = "Eu sou um estudante universitário.";
    text[3] = "Você me ajudar a carregar meus livros?";
}
voz = 0;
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
sonido[0] = 0;
sonido[1] = 1;
sonido[2] = 2;
sonido[3] = 3;
saltar = 0;
chibi = 1;
if (audio_exists(sonido[linea]))
{
}
AF = scr;
scr_save();
comenzar = 1;
