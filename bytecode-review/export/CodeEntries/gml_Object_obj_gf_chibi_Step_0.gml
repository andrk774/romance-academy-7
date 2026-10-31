if (room == rm_idiom)
{
    image_xscale = 4;
    image_yscale = 4;
    if (place_meeting(x, y, obj_mouse) && mouse_check_button_pressed(mb_left))
    {
        image_index = 3;
        alarm_set(0, 90);
        hearth = instance_create_depth(510, 450, depth + 1, obj_heart_small);
        hearth.image_xscale = random_range(1, 4);
        hearth.image_yscale = hearth.image_xscale;
        hearth.direction = irandom_range(45, 135);
        hearth.speed = random_range(4, 5.5);
    }
}
