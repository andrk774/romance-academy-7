scr_load();
old_quest = global.quest;
set_alarm = 1;
global.textbox = 0;
ini_open("Interfaz.ini");
global.idioma = ini_read_string("Interfaz", "Idioma", "ES");
global.Name = ini_read_string("Datos", "Nombre", "ES");
ini_close();
global.dado = choose(irandom_range(0, 10), irandom_range(5, 20));
