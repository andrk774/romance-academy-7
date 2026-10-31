if (argument0 == 0)
{
    instance_deactivate_object(obj_giffany_eyes);
    instance_deactivate_object(obj_giffany_mouth);
    instance_deactivate_object(obj_giffany_game);
    instance_activate_object(obj_giffany_2);
    obj_giffany_2.sprite_index = spr_excited;
}
if (argument0 == 1)
{
    obj_giffany_2.sprite_index = spr_talk_front;
}
if (argument0 == 2)
{
    instance_activate_object(obj_giffany_eyes);
    instance_activate_object(obj_giffany_mouth);
    instance_activate_object(obj_giffany_game);
    instance_deactivate_object(obj_giffany_2);
    obj_giffany_game.image_index = 1;
}
