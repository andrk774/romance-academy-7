if (global.love_points < 0)
{
    global.love_points = 0;
}
points_percent = -((global.love_points * argument2) / 100);
points = global.love_points;
if (argument0 > 0)
{
    global.love_points += floor((argument0 + (argument0 * ((global.carisma * 10) / 100))) - (argument0 * (global.damage / 100) * (global.power_ups + 1)));
    if (global.damage > 0)
    {
        global.damage -= argument1;
    }
}
else
{
    global.love_points += floor(points_percent + (points_percent * (global.damage / 100)));
    percent = -((global.love_points - points) / points) * 100;
    health_percent = (global.salud * percent) / 100;
    if (points <= 0)
    {
        global.salud -= ((global.damage * 25) / 100);
    }
    else if (points > 0)
    {
        global.salud -= (health_percent + ((health_percent * global.damage) / 100));
    }
    if (points <= 0 && points_percent == 100)
    {
        global.salud -= global.damage;
    }
    if (global.damage < 100)
    {
        global.damage += argument1;
    }
    if (global.love_points <= 0 && global.damage == 0)
    {
        global.salud -= ((global.salud * argument2) / 100);
    }
}
if (obj_hud_text.love_points < 0)
{
    global.salud -= obj_hud_text.love_points;
    obj_hud_text.love_points = 0;
}
if (global.salud <= 0)
{
    global.salud = 0;
}
