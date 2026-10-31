event_user(0);
event_user(1);
if (love_points < global.love_points)
{
    love_points += 1;
}
if (love_points > global.love_points)
{
    love_points -= 1;
}
if (love_points != global.love_points)
{
    obj_heart_small.image_speed = 1;
}
else
{
    obj_heart_small.image_speed = 0;
    if (love_points >= carisma_up && alarm_s == 1)
    {
        alarm_set(0, 60);
        alarm_s = 0;
    }
}
if (damage < global.damage)
{
    damage += 1;
}
if (damage > global.damage)
{
    damage -= 1;
}
if (salud < global.salud)
{
    salud += 1;
}
if (salud > global.salud)
{
    salud -= 1;
}
if (p_ups < global.power_ups)
{
    p_ups += 1;
}
if (p_ups > global.power_ups)
{
    p_ups -= 1;
}
if (carisma < global.carisma)
{
    carisma += 1;
}
if (carisma > global.carisma)
{
    carisma -= 1;
}
if (global.combo == 1)
{
    instance_deactivate_object(inst_100038);
    instance_deactivate_object(inst_100039);
}
else
{
    instance_activate_object(inst_100038);
    instance_activate_object(inst_100039);
}
if (salud <= 0)
{
    if (!instance_exists(obj_life_min))
    {
        instance_create_depth(858, 316, depth - 1, obj_life_min);
    }
}
