if (tipo == 1)
{
    sprite_index = spr_bt_start;
    if (place_meeting(x, y, obj_mouse) && mouse_check_button_pressed(mb_left) && image_alpha == 1)
    {
        room_goto_next();
    }
}
if (tipo == 2)
{
    sprite_index = spr_bt_quit;
    if (place_meeting(x, y, obj_mouse) && mouse_check_button_pressed(mb_left) && image_alpha == 1)
    {
        alarm_set(0, 90);
    }
}
if (tipo == 3)
{
    sprite_index = spr_bt_sh;
    if (place_meeting(x, y, obj_mouse) && mouse_check_button_pressed(mb_left) && image_alpha == 1)
    {
        global.dado = choose(irandom_range(0, 10), irandom_range(5, 15));
        if (global.dado == 7)
        {
            room_goto(room_test_giffany);
            audio_stop_all();
        }
        else
        {
            audio_play_sound(snd_error, 1, false);
        }
    }
}
