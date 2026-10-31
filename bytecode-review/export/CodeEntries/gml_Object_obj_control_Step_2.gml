if (init_window)
{
    if (is_border)
    {
        bwindow_init(window_get_width(), window_get_height(), window_handle());
        is_border = 0;
    }
    else
    {
        bwindow_reset(window_handle());
        is_border = 1;
    }
    init_window = 0;
}
if (keyboard_check_pressed(vk_escape))
{
    game_end();
}
