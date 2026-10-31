if (salud > global.salud)
{
    if (pos_salud_y > (old_y_salud - 5))
    {
        pos_salud_y += 0.5;
    }
    else
    {
        pos_salud_y = old_y_salud - 1;
    }
}
else
{
    pos_salud_y = old_y_salud;
}
if (carisma > global.carisma)
{
    if (pos_carisma_y == (old_y_carisma - 5))
    {
        pos_carisma_y = old_y_carisma + 1;
    }
    else
    {
        pos_carisma_y = old_y_carisma - 1;
    }
}
else
{
    pos_carisma_y = old_y_carisma;
}
if (damage > global.damage)
{
    if (pos_damage_y == (old_y_damage - 5))
    {
        pos_damage_y = old_y_damage + 1;
    }
    else
    {
        pos_damage_y = old_y_damage - 1;
    }
}
else
{
    pos_damage_y = old_y_damage;
}
if (p_ups > global.damage)
{
    if (pos_p_ups_y == (old_y_p_ups - 5))
    {
        pos_p_ups_y = old_y_p_ups + 0.5;
    }
    else
    {
        pos_p_ups_y = old_y_p_ups - 0.5;
    }
}
else
{
    pos_p_ups_y = old_y_p_ups;
}
