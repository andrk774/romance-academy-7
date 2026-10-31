love_points = global.love_points;
salud = global.salud;
damage = global.damage;
carisma = global.carisma;
p_ups = global.power_ups;
h_sub = 0;
h_x1 = 0;
h_x2 = 0;
alarm_s = 1;
carisma_up = 500;
pos_salud = 0;
pos_damage = 0;
pos_carisma = 0;
pos_p_ups = 0;
pos_x_old = 858;
pos_salud_y = 0;
pos_damage_y = 0;
pos_carisma_y = 0;
pos_p_ups_y = 0;
old_y_carisma = 197;
old_y_salud = 261;
old_y_damage = 391;
old_y_p_ups = 453;
alarm_set(1, 150);
if (global.idioma == "ES")
{
    PT = "PUNTOS DE AMOR";
    CA = "CARISMA";
    SA = "SALUD";
    VI = "VIDA";
    DA = "DAÑO";
    PU = "POWER UPS";
    DI = "DÍA";
    HO = "HORA";
}
else
{
    PT = "LOVE POINTS";
    CA = "CHARISMA";
    SA = "HEALTH";
    VI = "LIFES";
    DA = "DAMAGE";
    PU = "POWER UPS";
    DI = "DAY";
    HO = "HOUR";
}
