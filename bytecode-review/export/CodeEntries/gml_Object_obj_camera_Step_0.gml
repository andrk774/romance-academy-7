if (view_radius != 200 && obj_programers.mini != 1)
{
    view_radius += 10;
}
if (instance_exists(obj_giffany_anim_frame))
{
    obj = 34;
}
else if (instance_exists(obj_special))
{
    obj = 39;
}
else if (instance_exists(obj_no_soy))
{
    obj = 38;
}
else
{
    obj = 37;
}
if (keyboard_check_pressed(ord("A")))
{
    wall_l_locked = !wall_l_locked;
}
if (keyboard_check_pressed(ord("D")))
{
    wall_r_locked = !wall_r_locked;
}
if (keyboard_check_pressed(ord("W")))
{
    wall_u_locked = !wall_u_locked;
}
if (keyboard_check_pressed(ord("S")))
{
    wall_d_locked = !wall_d_locked;
}
if (wall_l_locked == 0)
{
    wall_l = obj.x - view_radius;
}
if (wall_r_locked == 0)
{
    wall_r = obj.x + view_radius;
}
if (wall_u_locked == 0)
{
    wall_u = obj.y - view_radius;
}
if (wall_d_locked == 0)
{
    wall_d = obj.y + view_radius;
}
view_xview = wall_l;
view_yview = wall_u;
window_set_position(view_xview, view_yview);
view_wview = wall_r - wall_l;
view_hview = wall_d - wall_u;
window_set_size(view_wview, view_hview);
if (view_radius > 0)
{
    surface_resize(application_surface, view_wview, view_hview);
}
