if (global.idioma == "ES")
{
    opcion_1 = "Salir";
    opcion_2 = "Reiniciar";
}
else if (global.idioma == "EN")
{
    opcion_1 = "Get out";
    opcion_2 = "Restart";
}
else if (global.idioma == "RU")
{
    opcion_1 = "выход";
    opcion_2 = "перезагружать";
}
else
{
    opcion_1 = "saída";
    opcion_2 = "reinicialização";
}
scr = "demo";
scr_opciones_no_wrong(2, opcion_1, opcion_2, "", scr);
obj_opcion.interactive = 1;
