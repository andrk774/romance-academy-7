if (keyboard_check_pressed(vk_enter))
{
    if (is_border)
    {
        bwindow_in_front(window_handle());
    }
    else
    {
        bwindow_not_front(window_handle());
    }
    init_window = 1;
}
if (!is_border && os_is_paused())
{
    bwindow_not_front(window_handle());
}
