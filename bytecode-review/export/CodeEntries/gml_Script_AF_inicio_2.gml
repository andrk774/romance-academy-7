if (global.idioma == "ES")
{
    opcion_1 = "Tus intereses.";
    opcion_2 = "¡¡¡SAMURÁIS!!!";
    opcion_3 = "¡CALAMARES!";
}
else if (global.idioma == "EN")
{
    opcion_1 = "Your interests.";
    opcion_2 = " 'Samurais !!!";
    opcion_3 = "SQUID";
}
else if (global.idioma == "RU")
{
    opcion_1 = "Ваши интересы.'";
    opcion_2 = "Самураи !!!";
    opcion_3 = "СКВИД";
}
else
{
    opcion_1 = "Seus interesses.";
    opcion_2 = " 'Samurais !!!";
    opcion_3 = "LULA";
}
scr = "inicio_2";
scr_opciones(3, opcion_1, opcion_2, opcion_3, scr);
