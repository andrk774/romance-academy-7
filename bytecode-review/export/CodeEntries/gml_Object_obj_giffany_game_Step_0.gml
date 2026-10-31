if (global.laught == 0)
{
    image_speed = 0;
    sprite_index = spr_giffany_1;
    if (global.quest == "inicio")
    {
        image_index = 0;
    }
    else
    {
        image_index = 1;
    }
}
else
{
    sprite_index = spr_laught;
    image_speed = 1;
}
