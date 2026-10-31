if (!file_exists("Interfaz.ini"))
{
    room_goto_next();
}
else
{
    room_goto(rm_menu);
}
