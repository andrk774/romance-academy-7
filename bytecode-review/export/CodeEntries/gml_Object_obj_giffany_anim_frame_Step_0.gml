if (sprite_index == spr_special_action && image_index == 37)
{
    image_index = 38;
    image_speed = 0;
}
if (move == 1)
{
    x -= 5;
}
if (keyboard_check(vk_left))
{
    x -= 5;
}
if (keyboard_check(vk_right))
{
    x += 5;
}
if (keyboard_check(vk_up))
{
    y -= 5;
}
if (keyboard_check(vk_down))
{
    y += 5;
}
debug = "Position= " + string(x) + ", " + string(y) + ".";
if (x < -150)
{
    obj_camera.view_radius = 0;
    instance_create_layer(x, y, layer, obj_no_soy);
    instance_destroy();
}
