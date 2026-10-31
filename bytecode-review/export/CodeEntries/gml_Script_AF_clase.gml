if (global.idioma == "ES")
{
    opcion_1 = "No sé cuál es mi clase.";
    opcion_2 = "También soy de la clase 3-A.";
}
else if (global.idioma == "EN")
{
    opcion_1 = "I do not know what my class.";
    opcion_2 = "I am also in class 3-A.";
}
else if (global.idioma == "RU")
{
    opcion_1 = "Я не знаю, что мой класс.";
    opcion_2 = "Я тоже в классе 3-A";
}
else
{
    opcion_1 = "Eu não sei o que a minha classe.";
    opcion_2 = "Eu também estou na classe 3-A.";
}
scr = "clase";
scr_opciones_no_wrong(2, opcion_1, opcion_2, "", scr);
