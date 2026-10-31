if (salud < global.salud)
{
    if (pos_salud == (pos_x_old - 7))
    {
        pos_salud += 0.5;
    }
    else
    {
        pos_salud = pos_x_old - 0.5;
    }
}
else
{
    pos_salud = pos_x_old;
}
if (damage < global.damage)
{
    if (pos_damage == (pos_x_old - 7))
    {
        pos_damage += 0.5;
    }
    else
    {
        pos_damage = pos_x_old - 0.5;
    }
}
else
{
    pos_damage = pos_x_old;
}
if (carisma < global.carisma)
{
    if (pos_carisma == (pos_x_old - 7))
    {
        pos_carisma += 0.5;
    }
    else
    {
        pos_carisma = pos_x_old - 0.5;
    }
}
else
{
    pos_carisma = pos_x_old;
}
if (pos_p_ups < global.power_ups)
{
    if (pos_p_ups == (pos_x_old - 7))
    {
        pos_p_ups += 0.5;
    }
    else
    {
        pos_p_ups = pos_x_old - 0.5;
    }
}
else
{
    pos_p_ups = pos_x_old;
}
