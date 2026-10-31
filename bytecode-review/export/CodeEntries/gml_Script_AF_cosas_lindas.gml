if (global.idioma == "ES")
{
    opcion_1 = "Me gustan mucho las mascotas";
    opcion_2 = "¡¿YA DIJE CALAMARES?!";
    opcion_3 = "¡Ranas!";
}
else if (global.idioma == "EN")
{
    opcion_1 = "I really like pets";
    opcion_2 = "Did I mention squid ?!";
    opcion_3 = "Frogs!";
}
else if (global.idioma == "RU")
{
    opcion_1 = "Я очень люблю домашних животных";
    opcion_2 = "Я уже говорил, кальмары?!";
    opcion_3 = "Лягушки!";
}
else
{
    opcion_1 = "Eu realmente gosto de animais de estimação";
    opcion_2 = "Eu mencionei lula?!";
    opcion_3 = "Rãs!";
}
scr = "cosas_lindas";
scr_opciones(3, opcion_1, opcion_2, opcion_3, scr);
