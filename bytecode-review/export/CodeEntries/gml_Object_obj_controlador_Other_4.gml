if (room == rm_game)
{
    alarm_set(0, 60);
}
ini_open("Interfaz.ini");
global.idioma = ini_read_string("Interfaz", "Idioma", "ES");
global.Name = ini_read_string("Datos", "Nombre", "ES");
ini_close();
