if (Load == 1)
{
    if (W < WW)
    {
        W += 5;
    }
    if (W > WW)
    {
        W -= 5;
    }
    if (H < HH)
    {
        H += 5;
    }
    if (H > HH)
    {
        H -= 5;
    }
    bW = WW;
    bH = HH;
    aspect = bW / bH;
    h = min(bH, H);
    w = h * aspect;
    window_center();
    display_set_gui_size(W, H);
    window_set_size(W, H);
    surface_resize(application_surface, display_get_gui_width(), display_get_gui_height());
    if (W == WW && H == HH && al == 1)
    {
        alarm_set(0, 60);
        al = 2;
    }
}
