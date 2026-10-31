if (file_exists("Data.ini"))
{
    ini_open("Data.ini");
    global.combo = ini_read_real("Data", "Combo", 0);
    global.love_points = ini_read_real("Data", "Love_points", 0);
    global.salud = ini_read_real("Data", "Health", 100);
    global.vidas = ini_read_real("Data", "Lifes", 3);
    global.carisma = ini_read_real("Data", "Charisma", 0);
    global.damage = ini_read_real("Data", "Damage", 0);
    global.power_ups = ini_read_real("Data", "Power_ups", 0);
    global.day = ini_read_real("Data", "Day", 1);
    global.hour = ini_read_real("Data", "Hour", 7);
    global.minutes = ini_read_real("Data", "Minutes", 0);
    global.quest = ini_read_string("Chaper", "Quest", "inicio");
    global.chaper = ini_read_real("Chaper", "Chaper", 1);
    ini_close();
}
else
{
    ini_open("Data.ini");
    global.combo = 0;
    global.love_points = 0;
    global.salud = 100;
    global.vidas = 3;
    global.carisma = 0;
    global.damage = 0;
    global.power_ups = 0;
    global.day = 1;
    global.hour = 7;
    global.minutes = 0;
    global.quest = "inicio";
    global.chaper = 1;
    ini_close();
    scr_save();
}
