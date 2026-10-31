Linea = argument0;
if (argument0 == 0)
{
    obj_giffany_game.sprite_index = spr_laught;
    obj_giffany_game.image_speed = 1;
    instance_deactivate_object(obj_giffany_eyes);
    instance_deactivate_object(obj_giffany_mouth);
}
if (argument0 == 1)
{
    instance_activate_object(obj_giffany_eyes);
    instance_activate_object(obj_giffany_mouth);
    obj_giffany_game.sprite_index = spr_giffany_1;
    obj_giffany_game.image_index = 2;
    obj_giffany_game.image_speed = 0;
}
